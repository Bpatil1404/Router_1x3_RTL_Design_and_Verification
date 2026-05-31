class source_monitor extends uvm_monitor;
	
	`uvm_component_utils(source_monitor);
	
	virtual router_if.SMON_MP vif;
	source_agent_config m_cfg;
	//uvm_analysis_port #(source_xtn) monitor_port;
	
	extern function new(string name="source_monitor",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task collect_data();
	extern function void report_phase(uvm_phase phase);
	
endclass

function source_monitor::new(string name="source_monitor",uvm_component parent);
	super.new(name,parent);
endfunction

function void source_monitor::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(source_agent_config)::get(this,"","source_agent_config",m_cfg)) begin
		`uvm_fatal("config","cannot get m_cfg from uvm_config_db, have you set it?")
	end
endfunction

function void source_monitor::connect_phase(uvm_phase phase);
	vif=m_cfg.vif;
endfunction

task source_monitor::run_phase(uvm_phase phase);
	forever
		collect_data();
endtask

task source_monitor::collect_data();
	source_xtn mon_data;
	begin
		mon_data = source_xtn::type_id::create("mon_data");
		@(vif.src_mon_cb);
		wait(vif.src_mon_cb.pkt_valid)
		wait(vif.src_mon_cb.busy==0)
			mon_data.header = vif.src_mon_cb.data_in;
			mon_data.payload_data = new[mon_data.header[7:2]];
			@(vif.src_mon_cb);
			
			foreach(mon_data.payload_data[i])
				begin
					wait(vif.src_mon_cb.busy==0)
					mon_data.payload_data[i]=vif.src_mon_cb.data_in;
					@(vif.src_mon_cb);
				end
			wait(!vif.src_mon_cb.pkt_valid && !vif.src_mon_cb.busy)
				mon_data.parity=vif.src_mon_cb.data_in;
			repeat(2)
				@(vif.src_mon_cb);
			mon_data.err=vif.src_mon_cb.err;
			m_cfg.mon_data_count++;
			`uvm_info("source_monitor",$sformatf("printing from monitor \n %s",mon_data.sprint()),UVM_LOW)
			//monitor_port.write(mon_data);//analysis port to scoreboard
	end
endtask

function void source_monitor::report_phase(uvm_phase phase);
	`uvm_info(get_type_name(), $sformatf("Report: Router source monitor sampled %0d transaction",m_cfg.drv_data_count),UVM_LOW)
endfunction