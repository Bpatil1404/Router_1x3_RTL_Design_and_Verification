class router_env extends uvm_env;

	`uvm_component_utils(router_env);
	
	router_virtual_sequencer v_seqrh;
	router_scoreboard sb_h;
	source_agt_top s_agt_top;
	dest_agnt_top d_agt_top;
	
	
	router_env_config e_cfg_h;
	
	extern function new(string name="router_env",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void start_of_simulation_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
endclass

function router_env::new(string name="router_env",uvm_component parent);
	super.new(name,parent);
endfunction
	
function void router_env::build_phase(uvm_phase phase);

	if(!uvm_config_db #(router_env_config)::get(this,"","router_env_config",e_cfg_h))
		`uvm_fatal("env_Config","cannot get() e_cfg_h from uvm_config_db. Have you set() it?")
	
	if(e_cfg_h.has_virtual_sequencer)
		v_seqrh=router_virtual_sequencer::type_id::create("v_seqrh",this);
	
	if(e_cfg_h.has_scoreboard)
		sb_h=router_scoreboard::type_id::create("sb_h",this);
	
	if(e_cfg_h.has_s_agent)
		s_agt_top=source_agt_top::type_id::create("s_agt_top",this);
	
	if(e_cfg_h.has_d_agent)
		d_agt_top=dest_agnt_top::type_id::create("d_agt_top",this);
		
	
	
	super.build_phase(phase);
	
endfunction

function void router_env::start_of_simulation_phase(uvm_phase phase);
	super.start_of_simulation_phase(phase);
	uvm_top.print_topology;
endfunction

function void router_env::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
if(e_cfg_h.has_virtual_sequencer)
	begin
		if(e_cfg_h.has_s_agent)
			for(int i=0; i<e_cfg_h.no_of_source_agent; i++)
				v_seqrh.s_seqrh[i]=s_agt_top.s_agnth[i].s_seqrh;

		if(e_cfg_h.has_d_agent)
			for(int j=0; j<e_cfg_h.no_of_destination_agent; j++)
				v_seqrh.d_seqrh[j]=d_agt_top.d_agnt[j].d_seqrh;
	end
	
endfunction