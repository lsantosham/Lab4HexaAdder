module calc_top(  input  logic [9:0] SW,
						input  logic [1:0] KEY,
						output logic [9:0] LEDR,
						output logic [6:0] HEX5,
						output logic [6:0] HEX4,
						output logic [6:0] HEX3,
						output logic [6:0] HEX2,
						output logic [6:0] HEX1,
						output logic [6:0] HEX0 );
	
	logic [7:0] a, b, sum;
	
	always_comb begin
		sum = a + b;
	end
	
	always_ff @(posedge KEY[1]) begin
	
		if(KEY[0]) begin
			
			if (SW[9]) begin
				a[3:0] <= SW[3:0];
			end
			
			if (SW[8]) begin
				b[3:0] <= SW[3:0];
			end
			
		end else begin
			a <= 0;
			b <= 0;
		end
	
	end
	
	sevenseg(b[3:0], HEX3);
	sevenseg(a[3:0], HEX5);
	sevenseg(sum[7:4], HEX1);
	sevenseg(sum[3:0], HEX0);
	assign LEDR = SW;
	
	assign HEX4 = 7'b0001111;
	assign HEX2 = 7'b0111110;
	
endmodule