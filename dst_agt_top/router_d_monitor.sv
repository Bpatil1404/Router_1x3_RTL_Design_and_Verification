class dest_monitor extends uvm_monitor;
	
	`uvm_component_utils(dest_monitor);
	virtual router_if.DMON_MP vif;
	dest_agnt_config m_cfg;
	
	//uvm_anaysis_port #(dest_xtn) monitor_port;
	
	extern function new(string name ="dest_monitor",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task collect_data();
	extern function void report_phase(uvm_phase phase);
	
endclass

function dest_monitor::new(string name ="dest_monitor",uvm_component parent);
	super.new(name,parent);
endfunction

function void dest_monitor::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db #(dest_agnt_config)::get(this,"","dest_agnt_config",m_cfg))
		`uvm_fatal("config","cnannot get m_cfg from uvm_config_db. have you set it?")
endfunction

function void dest_monitor::connect_phase(uvm_phase phase);
	super.build_phase(phase);
	
	vif = m_cfg.vif;
endfunction

task dest_monitor::run_phase(uvm_phase phase);
	forever
		collect_data();
endtask

task dest_monitor::collect_data();
	dest_xtn mon_data;
	mon_data=dest_xtn::type_id::create("mon_data");
	
	repeat(2) @(vif.dest_mon_cb);
	wait(vif.dest_mon_cb.read_en)
	@(vif.dest_mon_cb);
	
	mon_data.header = vif.dest_mon_cb.data_out;
	mon_data.payload_data=new[mon_data.header[7:2]];
	@(vif.dest_mon_cb);
	
	foreach(mon_data.payload_data[i])
		begin
			mon_data.payload_data[i] = vif.dest_mon_cb.data_out;
			@(vif.dest_mon_cb);
		end
	
	mon_data.parity =vif.dest_mon_cb.data_out;
	@(vif.dest_mon_cb);
	m_cfg.mon_data_count++;
	
	`uvm_info("SOURCE MONITOR",$sformatf("printing from monitor \n %s",mon_data.sprint()),UVM_LOW)
	
	//monitor_port.write(mon_data);
endtask

function void dest_monitor::report_phase(uvm_phase phase);
	super.report_phase(phase);
	`uvm_info(get_type_name(),$sformatf("Report:router read driver sent %0d transaction",m_cfg.mon_data_count),UVM_LOW)
endfunction 