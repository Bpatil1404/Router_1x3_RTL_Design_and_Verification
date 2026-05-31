class router_test extends uvm_test;
  `uvm_component_utils(router_test)

  router_env         envh;
  router_env_config  e_cfg_h;
  source_agent_config s_cfg[];
  dest_agnt_config d_cfg[];
  
  int no_of_source_agent      = 1;
  int no_of_destination_agent = 3;
  
  
	extern function new(string name="router_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void config_router();
endclass

function router_test::new(string name = "router_test", uvm_component parent);
    super.new(name, parent);
  endfunction
  
function void router_test::build_phase(uvm_phase phase);
         
	super.build_phase(phase);
    e_cfg_h = router_env_config::type_id::create("e_cfg_h");
	
	if(e_cfg_h.has_s_agent)
		e_cfg_h.s_cfg = new[no_of_source_agent];
	
	if(e_cfg_h.has_d_agent)
		e_cfg_h.d_cfg = new[no_of_destination_agent];
	
	config_router();
	
	uvm_config_db #(router_env_config)::set(this,"*","router_env_config",e_cfg_h);
	
	envh = router_env::type_id::create("envh", this);
	
endfunction
function void router_test::config_router();

   // Write agents
   if (e_cfg_h.has_s_agent) begin
      s_cfg = new[no_of_source_agent];
      foreach (s_cfg[i]) begin
         s_cfg[i] = source_agent_config::type_id::create($sformatf("s_cfg[%0d]", i));
         
         if (!uvm_config_db#(virtual router_if)::get(this, "", $sformatf("vif_%0d", i), s_cfg[i].vif))
            `uvm_fatal("VIF CONFIG - source","Cannot get() interface for source agent[%0d] from config DB")

         s_cfg[i].is_active = UVM_ACTIVE;
         e_cfg_h.s_cfg[i] = s_cfg[i];
      end
   end
//.............
   // Read agents
   if (e_cfg_h.has_d_agent) begin
      d_cfg = new[no_of_destination_agent];
      foreach (d_cfg[i]) begin
         d_cfg[i] = dest_agnt_config::type_id::create($sformatf("d_cfg[%0d]", i));
         
         if (!uvm_config_db#(virtual router_if)::get(this, "", $sformatf("vif_%0d", i), d_cfg[i].vif))
            `uvm_fatal("VIF CONFIG - dest","Cannot get() interface for dest agent[%0d] from config DB")

         d_cfg[i].is_active = UVM_ACTIVE;
         e_cfg_h.d_cfg[i] = d_cfg[i];
      end
   end
   e_cfg_h.no_of_source_agent     = no_of_source_agent;
   e_cfg_h.no_of_destination_agent    = no_of_destination_agent;

endfunction

		// SEQUENCE CLASSES source
		// small packet test
class source_small_pkt_test extends router_test;

	`uvm_component_utils(source_small_pkt_test)
	
	source_small_pkt source_seqh;
	dest_seq1 dst_sq1;
	
	bit[1:0] addr;
	
	extern function new(string name ="source_small_pkt_test", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function source_small_pkt_test::new(string name ="source_small_pkt_test", uvm_component parent);
	super.new(name,parent);
endfunction

function void source_small_pkt_test::build_phase(uvm_phase phase);
	
	super.build_phase(phase);
	source_seqh=source_small_pkt::type_id::create("source_seqh");
	dst_sq1=dest_seq1::type_id::create("dst_sq1");

endfunction

task source_small_pkt_test::run_phase(uvm_phase phase);
	phase.raise_objection(this);
		begin
			//addr ={$random}%3;
			addr = 2'b01;
			uvm_config_db #(bit[1:0])::set(this,"*","bit[1:0]",addr);
			uvm_config_db #(bit[1:0])::set(this,"*","value",addr);
		//	source_seqh.start(envh.v_seqrh);
			fork
				source_seqh.start(envh.s_agt_top.s_agnth[0].s_seqrh);
				dst_sq1.start(envh.d_agt_top.d_agnt[addr].d_seqrh);
			join
		end
	#100;
	phase.drop_objection(this);
endtask

// medium packet test
		
class source_medium_pkt_test extends router_test;

	`uvm_component_utils(source_medium_pkt_test)
	
	source_medium_pkt source_seqh;
	bit[1:0] addr;
	
	extern function new(string name ="source_medium_pkt_test", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function source_medium_pkt_test::new(string name ="source_medium_pkt_test", uvm_component parent);
	super.new(name,parent);
endfunction

function void source_medium_pkt_test::build_phase(uvm_phase phase);
	
	super.build_phase(phase);
	source_seqh=source_medium_pkt::type_id::create("source_seqh");

endfunction

task source_medium_pkt_test::run_phase(uvm_phase phase);
	phase.raise_objection(this);
		begin
			addr ={$random}%3;
			uvm_config_db #(bit[1:0])::set(this,"*","bit[1:0]",addr);
			//source_seqh.start(envh.v_seqrh);
			source_seqh.start(envh.s_agt_top.s_agnth[0].s_seqrh);
		end
	#100;
	phase.drop_objection(this);
endtask


// big packet test
		
class source_big_pkt_test extends router_test;

	`uvm_component_utils(source_big_pkt_test)
	
	source_big_pkt source_seqh;
	bit[1:0] addr;
	
	extern function new(string name ="source_big_pkt_test", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function source_big_pkt_test::new(string name ="source_big_pkt_test", uvm_component parent);
	super.new(name,parent);
endfunction

function void source_big_pkt_test::build_phase(uvm_phase phase);
	
	super.build_phase(phase);
	source_seqh=source_big_pkt::type_id::create("source_seqh");

endfunction

task source_big_pkt_test::run_phase(uvm_phase phase);
	phase.raise_objection(this);
		begin
			addr ={$random}%3;
			uvm_config_db #(bit[1:0])::set(this,"*","bit[1:0]",addr);
			//source_seqh.start(envh.v_seqrh);
			source_seqh.start(envh.s_agt_top.s_agnth[0].s_seqrh);
		end
	#100;
	phase.drop_objection(this);
	
endtask

// big packet test
		
class source_err_pkt_test extends router_test;

	`uvm_component_utils(source_err_pkt_test)
	
	source_err_pkt source_seqh;
	bit[1:0] addr;
	
	extern function new(string name ="source_err_pkt_test", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function source_err_pkt_test::new(string name ="source_err_pkt_test", uvm_component parent);
	super.new(name,parent);
endfunction

function void source_err_pkt_test::build_phase(uvm_phase phase);
	
	super.build_phase(phase);
	source_seqh=source_err_pkt::type_id::create("source_seqh");

endfunction

task source_err_pkt_test::run_phase(uvm_phase phase);
	phase.raise_objection(this);
		begin
			addr ={$random}%3;
			uvm_config_db #(bit[1:0])::set(this,"*","bit[1:0]",addr);
			//source_seqh.start(envh.v_seqrh);
			source_seqh.start(envh.s_agt_top.s_agnth[0].s_seqrh);
		end
	#100;
	phase.drop_objection(this);
	
endtask