/*
tb_sub_bytes.v - sub_bytes Testbench

	Tests the SubBytes transformation on full 128-bit states
	
	Vector sources:
		NIST FIPS 197 Appendix B - Cipher Example
	
	Authors:
		Andrea Lee Mei Jin 		34367047
		Elisa Naily Mohd Yazid 	33590745
	
*/

`timescale 1ns/1ps

module tb_sub_bytes;

	// DUT signals
	reg  [127:0] state_in;
	wire [127:0] state_out;
	
	// DUT instantiation
	sub_bytes dut (
		.state_in (state_in),
		.state_out(state_out)
	);
	
	// Test vectors — 10 rounds from NIST FIPS 197 Appendix B
	parameter NUM_VECTORS = 10;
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
	
		// SubBytes input/output pairs from NIST FIPS 197 Appendix B
		// Plaintext: 3243f6a8885a308d313198a2e0370734
		// Key: 2b7e151628aed2a6abf7158809cf4f3c
 
		// Round 1
		test_in[0] = 128'h193de3bea0f4e22b9ac68d2ae9f84808;
		test_out[0] = 128'hd42711aee0bf98f1b8b45de51e415230;
		
		// Round 2
		test_in[1] = 128'ha49c7ff2689f352b6b5bea43026a5049;
		test_out[1] = 128'h49ded28945db96f17f39871a7702533b;
		
		// Round 3
		test_in[2] = 128'haa8f5f0361dde3ef82d24ad26832469a;
		test_out[2] = 128'hac73cf7befc111df13b5d6b545235ab8;
		
		// Round 4
		test_in[3] = 128'h486c4eee671d9d0d4de3b138d65f58e7;
		test_out[3] = 128'h52502f2885a45ed7e311c807f6cf6a94;
		
		// Round 5
		test_in[4] = 128'he0927fe8c86363c0d9b1355085b8be01;
		test_out[4] = 128'he14fd29be8fbfbba35c89653976cae7c;
		
		// Round 6
		test_in[5] = 128'hf1006f55c1924cef7cc88b325db5d50c;
		test_out[5] = 128'ha163a8fc784f29df10e83d234cd503fe;
		
		// Round 7
		test_in[6] = 128'h260e2e173d41b77de86472a9fdd28b25;
		test_out[6] = 128'hf7ab31f02783a9ff9b4340d354b53d3f;
		
		// Round 8
		test_in[7] = 128'h5a4142b11949dc1fa3e019657a8c040c;
		test_out[7] = 128'hbe832cc8d43b86c00ae1d44dda64f2fe;
		
		// Round 9
		test_in[8] = 128'hea835cf00445332d655d98ad8596b0c5;
		test_out[8] = 128'h87ec4a8cf26ec3d84d4c46959790e7a6;
		
		// Round 10
		test_in[9] = 128'heb40f21e592e38848ba113e71bc342d2;
		test_out[9] = 128'he9098972cb31075f3d327d94af2e2cb5;
		
		// Initialise
		state_in   = 128'b0;
		pass_count = 0;
		fail_count = 0;
		
		$display("==========================================================================");
		$display("sub_bytes Testbench");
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
		$dumpfile("sim/sub_bytes_sim.vcd");
		$dumpvars(0, tb_sub_bytes);
	end
	
endmodule