`timescale 1ns / 1ps
module top;

	import uvm_pkg::*;
	import router_test_pkg::*;
	
	bit clk;
	
	always #10 clk=~clk;
	
	//instantiate 4 interface 
	
	router_if in(clk);	//source
	router_if in0(clk);	//dest-0
	router_if in1(clk);	//dest-1
	router_if in2(clk);	//dest-2
	
	//rtl instantiate and maping to interface
	router_top DUV (.clock(clk),
					.resetn(in.rstn),
					.pkt_valid(in.pkt_valid),
					.data_in(in.data_in),
					.error(in.err),
					.busy(in.busy),
					
					.read_enb_0(in0.read_en),
					.vld_out_0(in0.valid_out),
					.data_out_0(in0.data_out),
					
					.read_enb_1(in1.read_en),
					.vld_out_1(in1.valid_out),
					.data_out_1(in1.data_out),
					
					.read_enb_2(in2.read_en),
					.vld_out_2(in2.valid_out),
					.data_out_2(in2.data_out));
					

	initial
		begin
			`ifdef VCS
			$fsdbdumpvars(0, top);
			`endif
			
			uvm_config_db #(virtual router_if)::set(null, "*", "vif_0", in);
			uvm_config_db #(virtual router_if)::set(null, "*", "vif_1", in0);
			uvm_config_db #(virtual router_if)::set(null, "*", "vif_2", in1);
			uvm_config_db #(virtual router_if)::set(null, "*", "vif_3", in2);
			
			run_test("router_test");
		end

endmodule
