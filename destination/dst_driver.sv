//dst driver
class dst_driver extends uvm_driver#(dst_xtn);

	`uvm_component_utils(dst_driver)

	virtual apb_if vif;
	dst_agt_config dst_cfg;

	dst_xtn req;

	extern function new(string name="dst_driver",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task drive(dst_xtn req);
endclass

function dst_driver::new(string name="dst_driver",uvm_component parent);
	super.new(name,parent);
endfunction

function void dst_driver::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(dst_agt_config)::get(this,"","dst_agt_config",dst_cfg))
		`uvm_fatal("CONFIG","Can't get dst_cfg")
endfunction

function void dst_driver::connect_phase(uvm_phase phase);
	vif=dst_cfg.vif;
endfunction

task dst_driver::run_phase(uvm_phase phase);
	forever begin
		//seq_item_port.get_next_item(req);
		drive(req);
		//seq_item_port.item_done(req);
	end
endtask

task dst_driver::drive(dst_xtn req);
	req=dst_xtn::type_id::create("req");
	
	//@(vif.rd_drv_cb);

	while(vif.rd_drv_cb.psel!==1)
		@(vif.rd_drv_cb);
	
	if(vif.rd_drv_cb.pwrite==0)begin
		while(vif.rd_drv_cb.penable!==1)
			@(vif.rd_drv_cb);
		if(vif.rd_drv_cb.pwrite)
			vif.rd_drv_cb.prdata<=$random;
		
		vif.rd_drv_cb.pready<=1'b1;
		$display("in the destination driverrrrr");
	end

		req.prdata=vif.rd_drv_cb.prdata;
		$display("prdata is %0h",req.prdata);
		`uvm_info("DST_DRIVER",$sformatf("Printing from Destination Driver \n %s",req.sprint()),UVM_LOW)
		@(vif.rd_drv_cb);
	//	@(vif.rd_drv_cb);

endtask
