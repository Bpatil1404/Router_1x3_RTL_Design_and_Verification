class dest_sequence extends uvm_sequence #(dest_xtn);

	`uvm_object_utils(dest_sequence)
	bit [1:0]a;
	extern function new(string name ="dest_sequence");
endclass

function dest_sequence::new(string name ="dest_sequence");
	super.new(name);
endfunction

//sequence 1

class dest_seq1 extends dest_sequence;

	`uvm_object_utils(dest_seq1);
	
	extern function new(string name = "dest_seq1");
	extern task body();
endclass

function dest_seq1::new(string name ="dest_seq1");
	super.new(name);
	
endfunction

task dest_seq1::body();

	//if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"value",a))
	//	`uvm_fatal(get_type_name(),"cannot get dest addr from uvm_config_db, have you set() it?")
	
	$display("I'am in destination sequence%b",a);
	
	req=dest_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize with {no_of_cycle inside {[1:29]};});
	`uvm_info("ROUTER DEST SEQUENCE",$sformatf("Printing form sequence \n %s",req.sprint()),UVM_HIGH)
	finish_item(req);
endtask

class dest_seq2 extends dest_sequence;

	`uvm_object_utils(dest_seq2);
	
	extern function new(string name = "dest_seq2");
	extern task body();
endclass

function dest_seq2::new(string name ="dest_seq2");
	super.new(name);
	
endfunction

task dest_seq2::body();

	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"value",a))
		`uvm_fatal(get_type_name(),"cannot get dest addr from uvm_config_db, have you set() it?")
	
	$display("I'am in destination sequence%b",a);
	
	req=dest_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize with {no_of_cycle inside {[30:63]};});
	`uvm_info("ROUTER DEST SEQUENCE",$sformatf("Printing form sequence \n %s",req.sprint()),UVM_HIGH)
	finish_item(req);
endtask