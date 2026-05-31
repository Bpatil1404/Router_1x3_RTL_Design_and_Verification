class router_scoreboard extends uvm_scoreboard;

	`uvm_component_utils(router_scoreboard)
	
	extern function new(string name="router_scoreboard", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
endclass

function router_scoreboard::new(string name ="router_scoreboard",uvm_component parent);
	super.new(name,parent);
endfunction

function void router_scoreboard::build_phase(uvm_phase phase);
	super.build_phase(phase);
endfunction