class source_driver extends uvm_driver #(source_xtn);
	`uvm_component_utils(source_driver);
	
	virtual router_if.SDRV_MP vif;
	source_agent_config m_cfg;
	
	extern function new(string name="source_driver",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task send_to_dut(source_xtn xtn);
	extern function void report_phase(uvm_phase phase);
endclass

function source_driver::new(string name="source_driver",uvm_component parent);
	super.new(name,parent);
endfunction

function void source_driver::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(source_agent_config)::get(this,"","source_agent_config",m_cfg)) begin
		`uvm_fatal("config","cannot get m_cfg from uvm_config_db, have you set it?")
	end

endfunction

function void source_driver::connect_phase(uvm_phase phase);
	vif=m_cfg.vif;
endfunction

task source_driver::run_phase(uvm_phase phase);
	super.run_phase(phase);
	
	@(vif.src_drv_cb);
	vif.src_drv_cb.rstn <=0;
	@(vif.src_drv_cb);
	vif.src_drv_cb.rstn <=1;
			
	forever
	begin
		seq_item_port.get_next_item(req);
		send_to_dut(req);
		seq_item_port.item_done();
		
	end
endtask

task source_driver::send_to_dut(source_xtn xtn);
	`uvm_info("source_driver",$sformatf("printing from driver \n %s",xtn.sprint()),UVM_LOW)
	
	@(vif.src_drv_cb);
	wait(vif.src_drv_cb.busy == 0);
	vif.src_drv_cb.pkt_valid <=1;
	vif.src_drv_cb.data_in <= xtn.header;
	@(vif.src_drv_cb);
	
	foreach(xtn.payload_data[i])
	begin
		wait(vif.src_drv_cb.busy == 0);
		`uvm_info("DRIVER", $sformatf( "[%0d]th payload sent",i), UVM_LOW);
		vif.src_drv_cb.data_in <= xtn.payload_data[i];
		@(vif.src_drv_cb);
	end
	wait(vif.src_drv_cb.busy == 0);
	vif.src_drv_cb.pkt_valid <=0;
	vif.src_drv_cb.data_in <= xtn.parity;
	repeat(2)
	@(vif.src_drv_cb);
	
	xtn.err=vif.src_drv_cb.err;
	m_cfg.drv_data_count++;
	@(vif.src_drv_cb);
endtask

function void source_driver::report_phase(uvm_phase phase);
	`uvm_info(get_type_name(), $sformatf("Report: Router source driver send %0d transaction",m_cfg.drv_data_count),UVM_LOW)
endfunction