module bms_controller (
  input  wire       clk,
  input  wire       rst,
  input  wire [7:0] v1, v2, v3, v4, 
  input  wire [7:0] temp,           
  output reg  [3:0] bal_en,         
  output reg        contactor_on,  
  output reg        fault_flag,     
  output reg  [1:0] state           
);

  localparam [7:0] OV_TH   = 8'd210; 
  localparam [7:0] UV_TH   = 8'd150; 
  localparam [7:0] BAL_ON  = 8'd200; 
  localparam [7:0] BAL_OFF = 8'd198; 
  localparam [7:0] OT_TH   = 8'd60;  

  localparam [1:0] ST_NORMAL = 2'b00,
                   ST_BAL    = 2'b01,
                   ST_FAULT  = 2'b10;

  wire ov_fault  = (v1 >= OV_TH) || (v2 >= OV_TH) || (v3 >= OV_TH) || (v4 >= OV_TH);
  wire uv_fault  = (v1 <= UV_TH) || (v2 <= UV_TH) || (v3 <= UV_TH) || (v4 <= UV_TH);
  wire ot_fault  = (temp >= OT_TH);
  wire any_fault = ov_fault || uv_fault || ot_fault;
  wire need_bal  = (v1 > BAL_ON) || (v2 > BAL_ON) || (v3 > BAL_ON) || (v4 > BAL_ON);
  wire bal_done  = (v1 <= BAL_OFF) && (v2 <= BAL_OFF) && (v3 <= BAL_OFF) && (v4 <= BAL_OFF);

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      state        <= ST_NORMAL;
      bal_en       <= 4'b0000;
      contactor_on <= 1'b0;
      fault_flag   <= 1'b0;
    end else begin
      case (state)
        ST_NORMAL: begin
          contactor_on <= 1'b1;
          fault_flag   <= 1'b0;
          bal_en       <= 4'b0000;
          if (any_fault)     state <= ST_FAULT;
          else if (need_bal) state <= ST_BAL;
        end

        ST_BAL: begin
          contactor_on <= 1'b1;
          fault_flag   <= 1'b0;
          bal_en[0]    <= (v1 > BAL_ON);
          bal_en[1]    <= (v2 > BAL_ON);
          bal_en[2]    <= (v3 > BAL_ON);
          bal_en[3]    <= (v4 > BAL_ON);
          if (any_fault)     state <= ST_FAULT;
          else if (bal_done) state <= ST_NORMAL;
        end

        ST_FAULT: begin
          contactor_on <= 1'b0;
          fault_flag   <= 1'b1;
          bal_en       <= 4'b0000;
          state        <= ST_FAULT; 
        end

        default: begin
          contactor_on <= 1'b0;
          fault_flag   <= 1'b1;
          bal_en       <= 4'b0000;
          state        <= ST_FAULT;
        end
      endcase
    end
  end

endmodule