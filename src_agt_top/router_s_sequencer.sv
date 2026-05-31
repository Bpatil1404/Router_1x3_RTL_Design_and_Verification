class source_sequencer extends uvm_sequencer #(source_xtn);
	
	`uvm_component_utils(source_sequencer);
	
	extern function new(string name="source_sequencer",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
endclass

function source_sequencer::new(string name="source_sequencer",uvm_component parent);
	super.new(name,parent);
endfunction

function void source_sequencer::build_phase(uvm_phase phase);
	super.build_phase(phase);
endfunction