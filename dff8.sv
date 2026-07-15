module dff8 (
    input  logic       clk,    // Clock
    input  logic       rstn,   // Synchronous active-low reset
    input  logic       en,     // Write/Enable signal
    input  logic [7:0] D,      // Data input
    output logic [7:0] Q       // Data output
);

    always_ff @(posedge clk) begin

        
        if (!rstn)
            Q <= 8'b0;
        else if (en)
            Q <= D;
    end

endmodule
