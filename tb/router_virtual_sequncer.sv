class router_virtual_sequencer extends uvm_sequencer #(uvm_sequence_item);

	`uvm_component_utils(router_virtual_sequencer)
	source_sequencer s_seqrh[];
	dest_sequencer d_seqrh[];
	
	router_env_config  e_cfg_h;
	
	extern function new(string name="router_virtual_sequencer",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
endclass

function router_virtual_sequencer::new(string name="router_virtual_sequencer",uvm_component parent);
	super.new(name,parent);
endfunction

function void router_virtual_sequencer::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db #(router_env_config)::get(this,"","router_env_config",e_cfg_h))
	`uvm_fatal("CONFIG","cannot get() e_cfg from uvm_config_db. Have you set() it?")

	s_seqrh=new[e_cfg_h.no_of_source_agent];
	d_seqrh=new[e_cfg_h.no_of_destination_agent];
endfunction
