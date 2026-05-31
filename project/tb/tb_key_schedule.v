/*
tb_key_schedule.v - key_schedule Testbench

	Tests the combinational key schedule module
	
	Vector sources:
		NIST FIPS 197 Appendix B - Cipher Example
	
	Authors:
		Andrea Lee Mei Jin 		34367047
		Elisa Naily Mohd Yazid 	33590745
	
*/

`timescale 1ns/1ps

module tb_key_schedule;
 
	// DUT signals
	reg  [127:0] current_key;
	reg  [3:0]   round_num;
	wire [127:0] next_key;
	
	// DUT instantiation
	key_schedule dut (
		.current_key(current_key),
		.round_num  (round_num),
		.next_key   (next_key)
	);
	
	// Test vectors — 10 rounds from NIST FIPS 197 Appendix B
	parameter NUM_VECTORS = 10;
	reg [127:0] test_current [0:NUM_VECTORS-1];
	reg [3:0]   test_round   [0:NUM_VECTORS-1];
	reg [127:0] test_next    [0:NUM_VECTORS-1];
	
	// Counters
	integer i;
	integer pass_count;
	integer fail_count;
	
	
	// Apply current_key + round_num, check next_key
	task run_vector;
		input integer idx;
		begin
			current_key = test_current[idx];
			round_num   = test_round[idx];
			#1;  // Allow combinational logic to settle
			
			if (next_key == test_next[idx]) begin
				$display("TEST %02d PASS: round=%02d  current=%032h  next=%032h",
					idx+1, test_round[idx], test_current[idx], next_key);
				pass_count = pass_count + 1;
			end else begin
				$display("TEST %02d FAIL: round=%02d  current=%032h",
					idx+1, test_round[idx], test_current[idx]);
				$display("Expected: %032h, Got: %032h", test_next[idx], next_key);
				fail_count = fail_count + 1;
			end
			
			#10;
		end
	endtask
	
	
	initial begin
	
		// Key schedule vectors from NIST FIPS 197 Appendix B
		// current_key = RK(N-1), round_num = N, next_key = RK(N)
		
		// Round 1: RK0 -> RK1
		test_current[0] = 128'h2b7e151628aed2a6abf7158809cf4f3c;
		test_round[0] = 4'd1;
		test_next[0] = 128'ha0fafe1788542cb123a339392a6c7605;
		
		// Round 2: RK1 -> RK2
		test_current[1] = 128'ha0fafe1788542cb123a339392a6c7605;
		test_round[1] = 4'd2;
		test_next[1] = 128'hf2c295f27a96b9435935807a7359f67f;
		
		// Round 3: RK2 -> RK3
		test_current[2] = 128'hf2c295f27a96b9435935807a7359f67f;
		test_round[2] = 4'd3;
		test_next[2] = 128'h3d80477d4716fe3e1e237e446d7a883b;
		
		// Round 4: RK3 -> RK4
		test_current[3] = 128'h3d80477d4716fe3e1e237e446d7a883b;
		test_round[3] = 4'd4;
		test_next[3] = 128'hef44a541a8525b7fb671253bdb0bad00;
		
		// Round 5: RK4 -> RK5
		test_current[4] = 128'hef44a541a8525b7fb671253bdb0bad00;
		test_round[4] = 4'd5;
		test_next[4] = 128'hd4d1c6f87c839d87caf2b8bc11f915bc;
		
		// Round 6: RK5 -> RK6
		test_current[5] = 128'hd4d1c6f87c839d87caf2b8bc11f915bc;
		test_round[5] = 4'd6;
		test_next[5] = 128'h6d88a37a110b3efddbf98641ca0093fd;
		
		// Round 7: RK6 -> RK7
		test_current[6] = 128'h6d88a37a110b3efddbf98641ca0093fd;
		test_round[6] = 4'd7;
		test_next[6] = 128'h4e54f70e5f5fc9f384a64fb24ea6dc4f;
		
		// Round 8: RK7 -> RK8
		test_current[7] = 128'h4e54f70e5f5fc9f384a64fb24ea6dc4f;
		test_round[7] = 4'd8;
		test_next[7] = 128'head27321b58dbad2312bf5607f8d292f;
		
		// Round 9: RK8 -> RK9
		test_current[8] = 128'head27321b58dbad2312bf5607f8d292f;
		test_round[8] = 4'd9;
		test_next[8] = 128'hac7766f319fadc2128d12941575c006e;
		
		// Round 10: RK9 -> RK10
		test_current[9] = 128'hac7766f319fadc2128d12941575c006e;
		test_round[9] = 4'd10;
		test_next[9] = 128'hd014f9a8c9ee2589e13f0cc8b6630ca6;
		
		// Initialise
		current_key = 128'b0;
		round_num   = 4'd0;
		pass_count  = 0;
		fail_count  = 0;
		
		$display("==========================================================================");
		$display("key_schedule Testbench");
		$display("Original key: 2b7e151628aed2a6abf7158809cf4f3c");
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
		$dumpfile("sim/key_schedule_sim.vcd");
		$dumpvars(0, tb_key_schedule);
	end
	
endmodule