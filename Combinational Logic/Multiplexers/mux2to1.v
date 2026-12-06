module top_module( 
    input a, b, sel,
    output out ); 
	//assign out = sel ? b : a;
    always @ (*) begin
        out = sel ? b : a;
    end
endmodule
