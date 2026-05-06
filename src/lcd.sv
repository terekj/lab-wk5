module lcd
(
    input  pclk,

    output LCD_DEN,

    output [4:0] LCD_B,
    output [5:0] LCD_G,
    output [4:0] LCD_R 
);

    // Timing parameters
    localparam H_ACTIVE = 480;
    localparam H_TOTAL  = 525;
    localparam V_ACTIVE = 272;
    localparam V_TOTAL  = 285;

    reg [9:0] x_pos;
    reg [8:0] y_pos;

   
    always @(posedge pclk or posedge rst) begin
        if (x_pos == H_TOTAL - 1) begin
            x_pos <= 0;
            y_pos <= (y_pos == V_TOTAL - 1) ? 0 : y_pos + 1;
        end else begin
            x_pos <= x_pos + 1;
        end
    end

    
    assign LCD_DE = (x_pos < H_ACTIVE) && (y_pos < V_ACTIVE);

    assign LCD_R = LCD_DE ? 5'd31 : 5'd0;
    assign LCD_G = 6'd0;
    assign LCD_B = 5'd0;

endmodule