class router_env_config extends uvm_object;
  `uvm_object_utils(router_env_config)

  // flags
  bit has_s_agent = 1;
  bit has_d_agent = 1;
  int no_of_source_agent;
  int no_of_destination_agent;
  bit has_scoreboard = 1;
  bit has_virtual_sequencer = 1;

  source_agent_config s_cfg[];
  dest_agnt_config    d_cfg[];
  
	extern function new(string name="router_env_config");
endclass


function router_env_config::new(string name = "router_env_config");
	super.new(name);
endfunction