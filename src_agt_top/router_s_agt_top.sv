class source_agt_top extends uvm_env;

	`uvm_component_utils(source_agt_top)
	router_env_config e_cfg_h;
	source_agent s_agnth[];
	int no_of_agent;
	
	extern function new(string name="source_agt_top",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
endclass 

function source_agt_top::new(string name ="source_agt_top",uvm_component parent);
	super.new(name,parent);
endfunction

function void source_agt_top::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(router_env_config)::get(this,"","router_env_config",e_cfg_h))
		`uvm_fatal("TB CONFIG", "can not get the env agent config from uvm_config")
	no_of_agent=e_cfg_h.no_of_source_agent;
	s_agnth=new[no_of_agent];
	
	foreach(s_agnth[i])
		begin
			uvm_config_db #(source_agent_config)::set(this,$sformatf("s_agnth[%0d]*",i),"source_agent_config",e_cfg_h.s_cfg[i]);
			s_agnth[i]= source_agent::type_id::create($sformatf("s_agnth[%0d]",i),this);
		end
endfunction