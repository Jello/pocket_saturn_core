module HPS2PAD (
	output     [ 6: 0] PDR1I,
	input      [ 6: 0] PDR1O,
	input      [ 6: 0] DDR1,
	output     [ 6: 0] PDR2I,
	input      [ 6: 0] PDR2O,
	input      [ 6: 0] DDR2,
	
	input      [15: 0] JOY1,
	input      [15: 0] JOY2,
	input              JOY2_ON             // a controller 2 is connected (else port 2 is empty, as before)
);

	// Ports 1 and 2: a digital pad each (the Pocket: controller 1, and controller 2 when one is connected, e.g. a
	// second Dock controller; without it port 2 reads back the pull-ups: nothing connected).
	always_comb begin
		PDR1I = (PDR1O & DDR1) | ~DDR1;
		if (DDR1[6:5] == 2'b10) begin
			case (PDR1O[6])
				1'b0:  PDR1I[3:0] = JOY1[15:12];
				1'b1:  PDR1I[3:0] = {JOY1[3],3'b100};
			endcase
		end else if (DDR1[6:5] == 2'b11) begin
			case (PDR1O[6:5])
				2'b00: PDR1I[3:0] = JOY1[ 7: 4];
				2'b01: PDR1I[3:0] = JOY1[15:12];
				2'b10: PDR1I[3:0] = JOY1[11: 8];
				2'b11: PDR1I[3:0] = {JOY1[3],3'b100};
			endcase
		end
		
		PDR2I = (PDR2O & DDR2) | ~DDR2;
		if (!JOY2_ON) ;
		else if (DDR2[6:5] == 2'b10) begin
			case (PDR2O[6])
				1'b0:  PDR2I[3:0] = JOY2[15:12];
				1'b1:  PDR2I[3:0] = {JOY2[3],3'b100};
			endcase
		end else if (DDR2[6:5] == 2'b11) begin
			case (PDR2O[6:5])
				2'b00: PDR2I[3:0] = JOY2[ 7: 4];
				2'b01: PDR2I[3:0] = JOY2[15:12];
				2'b10: PDR2I[3:0] = JOY2[11: 8];
				2'b11: PDR2I[3:0] = {JOY2[3],3'b100};
			endcase
		end
	end
	
endmodule
