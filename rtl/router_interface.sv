interface router_if(input bit clk);
	
	//source signals
	
	logic rstn;
	logic [7:0] data_in;
	logic pkt_valid;
	logic err;
	logic busy;
	
	//destination signals
	
	logic [7:0] data_out;
	logic valid_out;
	logic read_en;
	
	//source driver cb
	clocking src_drv_cb @(posedge clk);
		default input #1 output #1;
		output rstn;
		output data_in;
		output pkt_valid;
		input err;
		input busy;
	endclocking
	
	//source monitor cb
	clocking src_mon_cb @(posedge clk);
		default input #1 output #1;
		input rstn;
		input data_in;
		input pkt_valid;
		input err;
		input busy;
	endclocking
	
	//destination driver cb
	clocking dest_drv_cb @(posedge clk);
		default input #1 output #1;
		output read_en;
		input valid_out;
	endclocking
	
	//destination monitor cb
	clocking dest_mon_cb @(posedge clk);
		default input #1 output #1;
		input data_out;
		input read_en;
		//why we don't have valid_out
	endclocking
	
	modport SDRV_MP (clocking src_drv_cb);
	
	modport SMON_MP (clocking src_mon_cb);
	
	modport DDRV_MP (clocking dest_drv_cb);
	
	modport DMON_MP (clocking dest_mon_cb);
	
endinterface
	