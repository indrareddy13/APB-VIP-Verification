class dst_monitor extends uvm_monitor;

	`uvm_component_utils(dst_monitor)

	virtual apb_if vif;
	dst_agt_config dst_cfg;

	extern function new(string name="dst_monitor",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task collect_data();
endclass

function dst_monitor::new(string name="dst_monitor",uvm_component parent);
	super.new(name,parent);
endfunction

function void dst_monitor::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(dst_agt_config)::get(this,"","dst_agt_config",dst_cfg))
		`uvm_fatal("CONFIG","Can't get src_cfg")
endfunction

function void dst_monitor::connect_phase(uvm_phase phase);
	vif=dst_cfg.vif;
endfunction

task dst_monitor::run_phase(uvm_phase phase);
	forever begin
		collect_data();
	end
endtask

task dst_monitor::collect_data();
	dst_xtn req;
	req=dst_xtn::type_id::create("req");


	@(vif.wr_mon_cb);
	while(vif.wr_mon_cb.penable!==1)
	@(vif.wr_mon_cb);
	$display("IN THE DESTINATION MONITORRRRRRRRRRRRRR");

	req.paddr=vif.rd_mon_cb.paddr;
	//req.pwdata=vif.rd_mon_cb.pwdata;
	req.psel=vif.rd_mon_cb.psel;
	req.pwrite=vif.rd_mon_cb.pwrite;
	req.penable=vif.rd_mon_cb.penable;
	req.pready=vif.rd_mon_cb.pready;
	//req.prdata=vif.rd_mon_cb.prdata;
	if(req.pwrite)
		req.pwdata=vif.rd_mon_cb.pwdata;
	else
		req.prdata=vif.rd_mon_cb.prdata;

//		@(vif.wr_mon_cb);

	`uvm_info("DST_MONITOR",$sformatf("Printing from Destination Monitor \n %s",req.sprint()),UVM_LOW)
endtask
