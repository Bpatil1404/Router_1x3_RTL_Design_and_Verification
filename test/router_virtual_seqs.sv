class router_virtual_sequence extends uvm_sequence #(uvm_sequence_item);

	`uvm_object_utils(router_virtual_sequence)
	
	source_sequencer s_seqrh[];
	dest_sequencer d_seqrh[];
	
	router_virtual_sequencer vsqrh;
	
	router_env_config  e_cfg_h;
	
	extern function new(string name="router_virtual_sequence");
	extern task body();
endclass

function router_virtual_sequence::new(string name="router_virtual_sequence");
	super.new(name);
endfunction

task router_virtual_sequence::body();
	if(!uvm_config_db #(router_env_config)::get(null,get_full_name(),"router_env_config",e_cfg_h))
		`uvm_fatal("CONFIG","cannot get e_cfg_h from uvm_config_db have you set")
		
		s_seqrh=new[e_cfg_h.no_of_source_agent];
		d_seqrh = new[e_cfg_h.no_of_destination_agent];
		
		assert($cast(vsqrh,m_sequencer))
		
	else
		begin
			`uvm_error("BODY","err in $cast of virtual sequencer")
		end
		
		foreach(s_seqrh[i])
			s_seqrh[i]=vsqrh.s_seqrh[i];
		foreach(d_seqrh[i])
			d_seqrh[i]=vsqrh.d_seqrh[i];
endtask

class small_pkt_vseq extends router_virtual_sequence;
	
	`uvm_object_utils(small_pkt_vseq)
	
	bit[1:0] addr;
	
	source_small_pkt s_small_pkt;
	dest_seq1	dst_seq1;
	
	extern function new(string name ="small_pkt_vseq");
	extern task body();
endclass


function small_pkt_vseq ::new(string name="small_pkt_vseq");
	super.new(name);
endfunction

task small_pkt_vseq::body();
	super.body();
	
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"bit[1:0]",addr))
		`uvm_fatal(get_type_name(),"cannot get addr from uvm_config_db have you set")
	
	s_small_pkt=source_small_pkt::type_id::create("s_small_pkt");
	
	dst_seq1 = dest_seq1::type_id::create("dst_seq1");
	
	
	fork
		begin
			s_small_pkt.start(s_seqrh[0]);
		end
		
		begin	
			if(addr ==2'b00)
			dst_seq1.start(d_seqrh[0]);
			if(addr == 2'b01)
			dst_seq1.start(d_seqrh[1]);
			if(addr == 2'b10)
			dst_seq1.start(d_seqrh[2]);
		end
	join
	
endtask