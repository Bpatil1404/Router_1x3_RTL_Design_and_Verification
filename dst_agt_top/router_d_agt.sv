class dest_agent extends uvm_agent;
	`uvm_component_utils(dest_agent);
	
	dest_agnt_config d_a_cfg;
	dest_monitor d_monh;
	dest_driver d_drvh;
	dest_sequencer d_seqrh;
	
	extern function new(string name = "dest_agent",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
endclass

function dest_agent::new(string name ="dest_agent",uvm_component parent);
	super.new(name,parent);
endfunction

function void dest_agent::build_phase(uvm_phase phase);
    super.build_phase(phase);
	if (!uvm_config_db#(dest_agnt_config)::get(this, "", "dest_agnt_config", d_a_cfg))
      `uvm_fatal("TB CONFIG", "can not get the dest agent config from uvm_config")

    
    d_monh = dest_monitor::type_id::create("d_monh", this);

    if (d_a_cfg.is_active == UVM_ACTIVE) begin
	
      d_drvh    = dest_driver::type_id::create("d_drvh", this);
      d_seqrh   = dest_sequencer::type_id::create("d_seqrh", this);
    end
endfunction

function void dest_agent::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	
	if(d_a_cfg.is_active == UVM_ACTIVE) 
	begin
		d_drvh.seq_item_port.connect(d_seqrh.seq_item_export);
	end
endfunction
