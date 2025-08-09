class src_monitor extends uvm_monitor;

	`uvm_component_utils(src_monitor)

	virtual apb_if vif;
	src_agt_config src_cfg;

	extern function new(string name="src_monitor",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task collect_data();
endclass

function src_monitor::new(string name="src_monitor",uvm_component parent);
	super.new(name,parent);
endfunction

function void src_monitor::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(src_agt_config)::get(this,"","src_agt_config",src_cfg))
		`uvm_fatal("CONFIG","Can't get src_cfg")
endfunction

function void src_monitor::connect_phase(uvm_phase phase);
	vif=src_cfg.vif;
endfunction

task src_monitor::run_phase(uvm_phase phase);
	forever begin
		collect_data();
	end
endtask

task src_monitor::collect_data();
	src_xtn req;
	req=src_xtn::type_id::create("req");

	@(vif.wr_mon_cb);
	
	@(vif.wr_mon_cb);
	
	req.paddr=vif.wr_mon_cb.paddr;
	req.pwdata=vif.wr_mon_cb.pwdata;
	req.psel=vif.wr_mon_cb.psel;
	req.pwrite=vif.wr_mon_cb.pwrite;
	req.penable=vif.wr_mon_cb.penable;
	req.pready=vif.wr_mon_cb.pready;
	req.prdata=vif.wr_mon_cb.prdata;

	//$display(req.penable); //0

	//@(vif.wr_mon_cb);


	
	$display(req.penable); //1

	while(req.penable!==1)
		@(vif.wr_mon_cb);

	req.penable=vif.wr_mon_cb.penable;

	//@(vif.wr_mon_cb);

	`uvm_info("SRC_MONITOR",$sformatf("Printing from Source Monitor \n %s",req.sprint()),UVM_LOW)

	
	
endtask
