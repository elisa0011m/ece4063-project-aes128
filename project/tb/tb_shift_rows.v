/*
tb_shift_rows.v - shift_rows Testbench

	Tests the ShifitRows transformation on full 128-bit states
	
	Vector sources:
		NIST FIPS 197 Appendix B - Cipher Example
	
	Authors:
		Andrea Lee Mei Jin 		34367047
		Elisa Naily Mohd Yazid 	33590745
	
*/

`timescale 1ns/1ps

module tb_shift_rows;

	// DUT signals
	reg  [127:0] state_in;
	wire [127:0] state_out;
	
	// DUT instantiation
	shift_rows dut (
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
	
		// ShiftRows input/output pairs from NIST FIPS 197 Appendix B
		// Key: 2b7e151628aed2a6abf7158809cf4f3c
		// SR_in  = state after SubBytes for each round
		// SR_out = state after ShiftRows for each round
		
		// Round 1
		test_in[0] = 128'hd42711aee0bf98f1b8b45de51e415230;
		test_out[0] = 128'hd4bf5d30e0b452aeb84111f11e2798e5;
		
		// Round 2
		test_in[1] = 128'h49ded28945db96f17f39871a7702533b;
		test_out[1] = 128'h49db873b453953897f02d2f177de961a;
		
		// Round 3
		test_in[2] = 128'hac73cf7befc111df13b5d6b545235ab8;
		test_out[2] = 128'hacc1d6b8efb55a7b1323cfdf457311b5;
		
		// Round 4
		test_in[3] = 128'h52502f2885a45ed7e311c807f6cf6a94;
		test_out[3] = 128'h52a4c89485116a28e3cf2fd7f6505e07;
		
		// Round 5
		test_in[4] = 128'he14fd29be8fbfbba35c89653976cae7c;
		test_out[4] = 128'he1fb967ce8c8ae9b356cd2ba974ffb53;
		
		// Round 6
		test_in[5] = 128'ha163a8fc784f29df10e83d234cd503fe;
		test_out[5] = 128'ha14f3dfe78e803fc10d5a8df4c632923;
		
		// Round 7
		test_in[6] = 128'hf7ab31f02783a9ff9b4340d354b53d3f;
		test_out[6] = 128'hf783403f27433df09bb531ff54aba9d3;
		
		// Round 8
		test_in[7] = 128'hbe832cc8d43b86c00ae1d44dda64f2fe;
		test_out[7] = 128'hbe3bd4fed4e1f2c80a642cc0da83864d;
		
		// Round 9
		test_in[8] = 128'h87ec4a8cf26ec3d84d4c46959790e7a6;
		test_out[8] = 128'h876e46a6f24ce78c4d904ad897ecc395;
		
		// Round 10
		test_in[9] = 128'he9098972cb31075f3d327d94af2e2cb5;
		test_out[9] = 128'he9317db5cb322c723d2e895faf090794;
		
		// Initialise
		state_in   = 128'b0;
		pass_count = 0;
		fail_count = 0;
		
		$display("==========================================================================");
		$display("shift_rows Testbench");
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
		$dumpfile("sim/shift_rows_sim.vcd");
		$dumpvars(0, tb_shift_rows);
	end
	
endmodule