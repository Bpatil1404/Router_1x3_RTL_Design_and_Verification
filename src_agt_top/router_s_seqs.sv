class source_sequence extends uvm_sequence #(source_xtn);
	
	`uvm_object_utils(source_sequence);
	

	
	extern function new(string name ="source_sequence");
endclass

function source_sequence::new(string name ="source_sequence");
	super.new(name);
endfunction

		// SMALL PACKET
		
class source_small_pkt extends source_sequence;
	
	`uvm_object_utils(source_small_pkt)
	
	bit [1:0] addr;
	
	extern function new(string name = "source_small_pkt");
	extern task body();
endclass

function source_small_pkt::new(string name ="source_small_pkt");
	super.new(name);
endfunction

task source_small_pkt::body();
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"bit[1:0]",addr))
		`uvm_fatal(get_type_name(),"cannot get() addr from uvm_config_db, have you set it?")
	
	req=source_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize() with {header[7:2] inside {[1:15]} && header[1:0] == addr;});
	`uvm_info(get_type_name(),$sformatf("printing from sequenece \n %s",req.sprint()),UVM_HIGH)
	finish_item(req);
endtask


		// medium PACKET
		
class source_medium_pkt extends source_sequence;
	
	`uvm_object_utils(source_medium_pkt)
	
	bit [1:0] addr;
	
	extern function new(string name = "source_medium_pkt");
	extern task body();
endclass

function source_medium_pkt::new(string name ="source_medium_pkt");
	super.new(name);
endfunction

task source_medium_pkt::body();
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"bit[1:0]",addr))
		`uvm_fatal(get_type_name(),"cannot get() addr from uvm_config_db, have you set it?")
	
	req=source_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize() with {header[7:2] inside {[16:30]} &&header[1:0] == addr;});
	`uvm_info(get_type_name(),$sformatf("printing from sequenece \n %s",req.sprint()),UVM_HIGH)
	finish_item(req);
endtask


		// big PACKET
		
class source_big_pkt extends source_sequence;
	
	`uvm_object_utils(source_big_pkt)
	
	bit [1:0] addr;
	
	extern function new(string name = "source_big_pkt");
	extern task body();
endclass

function source_big_pkt::new(string name ="source_big_pkt");
	super.new(name);
endfunction

task source_big_pkt::body();
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"bit[1:0]",addr))
		`uvm_fatal(get_type_name(),"cannot get() addr from uvm_config_db, have you set it?")
	
	req=source_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize() with {header[7:2] inside {[31:63]} &&header[1:0] == addr;});
	`uvm_info(get_type_name(),$sformatf("printing from sequenece \n %s",req.sprint()),UVM_HIGH)
	finish_item(req);
endtask

		// err PACKET
	
class source_err_pkt extends source_sequence;
	
	`uvm_object_utils(source_err_pkt)
	
	bit [1:0] addr;
	
	extern function new(string name = "source_err_pkt");
	extern task body();
endclass

function source_err_pkt::new(string name ="source_err_pkt");
	super.new(name);
endfunction

task source_err_pkt::body();
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"bit[1:0]",addr))
		`uvm_fatal(get_type_name(),"cannot get() addr from uvm_config_db, have you set it?")
	
	req=source_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize() with {header[7:2] inside {[1:15]} &&header[1:0] == addr;});
	req.parity={$random}%100;
	`uvm_info(get_type_name(),$sformatf("printing from sequenece \n %s",req.sprint()),UVM_HIGH)
	finish_item(req);
endtask
