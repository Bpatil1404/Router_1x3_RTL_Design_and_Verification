class dest_driver extends uvm_driver #(dest_xtn);

	`uvm_component_utils(dest_driver);
	virtual router_if.DDRV_MP vif;
	dest_agnt_config m_cfg;
	//dest_xtn xtn;
	
	extern function new(string name ="dest_driver",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task send_to_dut(dest_xtn xtn);
	extern function void report_phase(uvm_phase phase);
endclass 

function dest_driver::new(string name ="dest_driver",uvm_component parent);
	super.new(name,parent);
endfunction

function void dest_driver::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(dest_agnt_config)::get(this,"","dest_agnt_config",m_cfg))
		`uvm_fatal("config","cnannot get m_cfg from uvm_config_db. have you set it?")
endfunction

function void dest_driver::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	vif = m_cfg.vif;
endfunction

task dest_driver::run_phase(uvm_phase phase);
	super.run_phase(phase);
	
	forever begin 
		seq_item_port.get_next_item(req);
		send_to_dut(req);
		//xtn.print();
		seq_item_port.item_done;
	end
endtask

task dest_driver::send_to_dut(dest_xtn xtn);
    begin
        //`uvm_info("DEST DRIVER", $sformatf("printing from driver \n %s", xtn.sprint()), UVM_LOW)

        @(vif.dest_drv_cb);
        `uvm_info("DEST DRIVER", $sformatf("Waiting for valid_out to go high. Initial valid_out = %0b", vif.dest_drv_cb.valid_out), UVM_LOW)
        wait (vif.dest_drv_cb.valid_out==1)
        `uvm_info("DEST DRIVER", "valid_out signal is now HIGH", UVM_LOW)
        
        repeat(xtn.no_of_cycle) begin
            @(vif.dest_drv_cb);
            `uvm_info("DEST DRIVER", 
                $sformatf("Inside repeat: valid_out=%0b, read_en=%0b", vif.dest_drv_cb.valid_out, vif.dest_drv_cb.read_en), 
                UVM_LOW)
        end

        vif.dest_drv_cb.read_en <= 1;
        `uvm_info("DEST DRIVER", $sformatf("read_en set to 1"), UVM_LOW)

        $display(".....destination_driver_output....");

        wait (vif.dest_drv_cb.valid_out==0)
        `uvm_info("DEST DRIVER", "valid_out signal is now LOW", UVM_LOW)

        @(vif.dest_drv_cb);
        vif.dest_drv_cb.read_en <= 0;
        `uvm_info("DEST DRIVER", $sformatf("read_en set to 0 after valid_out went LOW"), UVM_LOW)

        $display(".....read en made low after valid out goes low....");
        m_cfg.drv_data_count++;

        repeat(2) @(vif.dest_drv_cb);
    end 
endtask


function void dest_driver::report_phase(uvm_phase phase);
	super.report_phase(phase);
	`uvm_info(get_type_name(),$sformatf("Report:router read driver sent %0d transaction",m_cfg.drv_data_count),UVM_LOW)
endfunction 