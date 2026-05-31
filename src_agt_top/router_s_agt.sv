class source_agent extends uvm_agent;
	`uvm_component_utils(source_agent)

	source_driver s_drvh;
	source_monitor s_monh;
	source_sequencer s_seqrh;
	source_agent_config s_a_cfg;
	
	extern function new(string name="source_agent",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
endclass

function source_agent::new(string name ="source_agent",uvm_component parent);
	super.new(name,parent);
endfunction

function void source_agent::build_phase(uvm_phase phase);
  if (!uvm_config_db#(source_agent_config)::get(this, "", "source_agent_config", s_a_cfg)) 
    `uvm_fatal("TB CONFIG", "cannot get the source agent config from uvm_config")

  super.build_phase(phase);
  s_monh = source_monitor::type_id::create("s_monh", this);

  if(s_a_cfg.is_active == UVM_ACTIVE) begin

    s_drvh = source_driver::type_id::create("s_drvh", this);
    s_seqrh = source_sequencer::type_id::create("s_seqrh", this);
  end
endfunction

function void source_agent::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	
	if(s_a_cfg.is_active == UVM_ACTIVE) 
	begin
		s_drvh.seq_item_port.connect(s_seqrh.seq_item_export);
	end
endfunction