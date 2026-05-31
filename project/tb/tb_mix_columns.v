/*
tb_mix_columns.v - mix_columns Testbench

	Tests the MixColumns transformation on full 128-bit states
	
	Vector sources:
		NIST FIPS 197 Appendix B - Cipher Example
	
	Authors:
		Andrea Lee Mei Jin 		34367047
		Elisa Naily Mohd Yazid 	33590745
	
*/

`timescale 1ns/1ps

module tb_mix_columns;

	// DUT signals
	reg  [127:0] state_in;
	wire [127:0] state_out;
	
	// DUT instantiation
	mix_columns dut (
		.state_in (state_in),
		.state_out(state_out)
	);
	
	// Test vectors — 9 rounds (round 10 skips MixColumns)
	parameter NUM_VECTORS = 9;
	reg [127:0] test_in  [0:NUM_VECTORS-1];
	reg [127:0] test_out [0:NUM_VECTORS-1];
	
	// Counters
	integer i;
	integer pass_count;
	integer fail_count;
	
	
	// Apply state, check combinational output
	task run_vector;
		input integer idx;
		begin
			state_in = test_in[idx];
			#1;  // Allow combinational logic to settle
			
			if (state_out == test_out[idx]) begin
				$display("TEST %02d PASS: in=%032h  out=%032h", idx+1, test_in[idx], state_out);
				pass_count = pass_count + 1;
			end else begin
				$display("TEST %02d FAIL: in=%032h", idx+1, test_in[idx]);
				$display("Expected: %032h, Got: %032h", test_out[idx], state_out);
				fail_count = fail_count + 1;
			end
			
			#10;
		end
	endtask
	
	
	initial begin
	
		// MixColumns input/output pairs from NIST FIPS 197 Appendix B
		// Note: Round 10 omits MixColumns per AES spec, so only 9 vectors
		
		// Round 1
		test_in[0] = 128'hd4bf5d30e0b452aeb84111f11e2798e5;
		test_out[0] = 128'h046681e5e0cb199a48f8d37a2806264c;
		
		// Round 2
		test_in[1] = 128'h49db873b453953897f02d2f177de961a;
		test_out[1] = 128'h584dcaf11b4b5aacdbe7caa81b6bb0e5;
		
		// Round 3
		test_in[2]  = 128'hacc1d6b8efb55a7b1323cfdf457311b5;
		test_out[2] = 128'h75ec0993200b633353c0cf7cbb25d0dc;
		
		// Round 4
		test_in[3] = 128'h52a4c89485116a28e3cf2fd7f6505e07;
		test_out[3] = 128'h0fd6daa9603138bf6fc0106b5eb31301;
		
		// Round 5
		test_in[4] = 128'he1fb967ce8c8ae9b356cd2ba974ffb53;
		test_out[4] = 128'h25d1a9adbd11d168b63a338e4c4cc0b0;
		
		// Round 6
		test_in[5] = 128'ha14f3dfe78e803fc10d5a8df4c632923;
		test_out[5] = 128'h4b868d6d2c4a8980339df4e837d218d8;
		
		// Round 7
		test_in[6] = 128'hf783403f27433df09bb531ff54aba9d3;
		test_out[6] = 128'h1415b5bf461615ec274656d7342ad843;
		
		// Round 8
		test_in[7] = 128'hbe3bd4fed4e1f2c80a642cc0da83864d;
		test_out[7] = 128'h00512fd1b1c889ff54766dcdfa1b99ea;
		
		// Round 9
		test_in[8] = 128'h876e46a6f24ce78c4d904ad897ecc395;
		test_out[8] = 128'h473794ed40d4e4a5a3703aa64c9f42bc;
		
		// Initialise
		state_in   = 128'b0;
		pass_count = 0;
		fail_count = 0;
		
		$display("==========================================================================");
		$display("mix_columns Testbench");
		$display("Plaintext: 3243f6a8885a308d313198a2e0370734");
		$display("Key:       2b7e151628aed2a6abf7158809cf4f3c");
		$display("==========================================================================");
		$display("--------------------------------------------------------------------------");
		
		for (i = 0; i < NUM_VECTORS; i = i + 1) begin
			run_vector(i);
		end
		
		$display("--------------------------------------------------------------------------");
		$display("[SUMMARY] Total: %0d/%0d tests passed", pass_count, NUM_VECTORS);
		
		if (fail_count == 0)
			$display("ALL TESTS PASSED");
		else
			$display("%0d TEST(S) FAILED", fail_count);
			
		$display("==========================================================================");
		$finish;
	end
	
	// Waveform dump
	initial begin
		$dumpfile("sim/mix_columns_sim.vcd");
		$dumpvars(0, tb_mix_columns);
	end
	
endmodule