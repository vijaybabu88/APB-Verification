import uvm_pkg::*;
`include "uvm_macros.svh"
`include "interface.sv"
`include "seq_item.sv"
`include "sequencer.sv"
`include "sequence.sv"
`include "driver.sv"
`include "input_monitor.sv"
`include "active_agent.sv"
`include "output_monitor.sv"
`include "passive_agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"
`include "dut.sv"

module tb;
		bit pclk,prst;
		apb_if inf(pclk,prst);		
		apb_design_n uut(.pclk(inf.pclk),
						 .prst(inf.prst),
						 .pen(inf.pen),
						 .psel(inf.psel),
						 .pready(inf.pready),
				         .pwrite(inf.pwrite),
						 .pwdata(inf.pwdata),
						 .paddr(inf.paddr),
						 .prdata(inf.prdata)
		);
				initial begin
						prst=1;
						#10;
						prst=0;
				end
				initial begin
						pclk=1'b1;
						forever #5 pclk=~pclk;
				end
				initial begin
	uvm_config_db#(virtual apb_if)::set(uvm_root::get(),"*","intf",inf);
						run_test("apb_test");
				end
endmodule
