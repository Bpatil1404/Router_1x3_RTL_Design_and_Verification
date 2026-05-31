class dest_agnt_config extends uvm_object;
	
	`uvm_object_utils(dest_agnt_config)
	
	virtual router_if vif;
	static int drv_data_count=0;
	static int mon_data_count=0;
	
	uvm_active_passive_enum is_active=UVM_ACTIVE;
	
	
	extern function new(string name ="dest_agnt_config");
endclass

function dest_agnt_config::new(string name ="dest_agnt_config");
	super.new(name);
endfunction