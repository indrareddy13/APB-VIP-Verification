class src_driver extends uvm_driver#(src_xtn);

	`uvm_component_utils(src_driver)

	virtual apb_if vif;
	src_agt_config src_cfg;

	extern function new(string name="src_driver",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task drive(src_xtn req);
endclass

function src_driver::new(string name="src_driver",uvm_component parent);
	super.new(name,parent);
endfunction

function void src_driver::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(src_agt_config)::get(this,"","src_agt_config",src_cfg))
		`uvm_fatal("CONFIG","Can't get src_cfg")
endfunction

function void src_driver::connect_phase(uvm_phase phase);
	vif=src_cfg.vif;
endfunction

task src_driver::run_phase(uvm_phase phase);
	forever begin
		seq_item_port.get_next_item(req);
		drive(req);
		seq_item_port.item_done();
	end
endtask

task src_driver::drive(src_xtn req);
	

	/*vif.wr_drv_cb.paddr<=req.paddr;
	vif.wr_drv_cb.psel<=req.psel;
	vif.wr_drv_cb.pwrite<=req.pwrite;
	vif.wr_drv_cb.penable<=1'b0;

	@(vif.wr_drv_cb)
	vif.wr_drv_cb.penable<=1'b1;
	//req.penable=vif.wr_drv_cb.penable;

	`uvm_info("SRC_DRIVER",$sformatf("Printing from Source Driver \n %s",req.sprint()),UVM_LOW)

	wait(vif.wr_drv_cb.pready!==1)
		vif.wr_drv_cb.penable<=1'b0;*/

	req.psel=1'b0;
	req.penable=1'b0;

	@(vif.wr_drv_cb);

	req.psel=1'b1;
	vif.wr_drv_cb.paddr<=req.paddr;
	//vif.wr_drv_cb.pwdata<=req.pwdata;
	vif.wr_drv_cb.psel<=req.psel;
	vif.wr_drv_cb.pwrite<=req.pwrite;
	vif.wr_drv_cb.penable<=1'b0;
	if(req.pwrite)
		vif.wr_drv_cb.pwdata<=req.pwdata;
	else
		vif.wr_drv_cb.pwdata<=32'h0;

	@(vif.wr_drv_cb);
	vif.wr_drv_cb.penable<=1'b1;
	req.penable=vif.wr_drv_cb.penable;

	`uvm_info("SRC_DRIVER",$sformatf("Printing from Source Driver \n %s",req.sprint()),UVM_LOW)

	@(vif.wr_drv_cb);
	//req.penable=1'b0;

	wait(req.pready!==1)
		vif.wr_drv_cb.penable<=1'b0;
	

	
endtask
