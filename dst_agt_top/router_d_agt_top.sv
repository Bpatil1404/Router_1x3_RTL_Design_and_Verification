class dest_agnt_top extends uvm_env;
	
	`uvm_component_utils(dest_agnt_top);
	router_env_config e_cfg_h;
	dest_agent d_agnt[];
	//int no_of_agent;
	
	extern function new(string name="dest_agnt_top",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
endclass

function dest_agnt_top::new(string name ="dest_agnt_top",uvm_component parent);
	super.new(name,parent);
endfunction

function void dest_agnt_top::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
    if (!uvm_config_db#(router_env_config)::get(this, "", "router_env_config", e_cfg_h)) 
      `uvm_fatal("TB CONFIG", "can not get the env config from uvm_config")
   // no_of_agent = e_cfg_h.no_of_destination_agent;
    d_agnt = new[e_cfg_h.no_of_destination_agent];

    foreach (d_agnt[i])
	begin
		d_agnt[i] = dest_agent::type_id::create($sformatf("d_agnt[%0d]", i), this);
		uvm_config_db#(dest_agnt_config)::set(this,$sformatf("d_agnt[%0d]*", i),"dest_agnt_config",e_cfg_h.d_cfg[i]);
		
    end
endfunction