class test extends uvm_test;
	`uvm_component_utils(test)
	
	env env_h;
	
	env_config env_cfg;
	src_agt_config src_cfg;
	dst_agt_config dst_cfg;

	bit has_sagent=1;
	bit has_dagent=1;
	
	extern function new(string name="test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void end_of_elaboration_phase(uvm_phase phase);
endclass

function test::new(string name="test",uvm_component parent);
	super.new(name,parent);
endfunction

function void test::build_phase(uvm_phase phase);
	super.build_phase(phase);
	env_cfg=env_config::type_id::create("env_cfg");

	if(has_sagent)
		src_cfg=src_agt_config::type_id::create("src_cfg");
	
	if(has_dagent)
		dst_cfg=dst_agt_config::type_id::create("dst_cfg");
	
	if(has_sagent)begin
		if(!uvm_config_db#(virtual apb_if)::get(this,"","apb_if",src_cfg.vif))
			`uvm_fatal("INTERFACE CONFIG","Failed to get interface config")
		env_cfg.src_cfg=src_cfg;
	end
	
	if(has_dagent)begin
		if(!uvm_config_db#(virtual apb_if)::get(this,"","apb_if",dst_cfg.vif))
			`uvm_fatal("INTERFACE CONFIG","Failed to get interface config")
		env_cfg.dst_cfg=dst_cfg;
	end

	uvm_config_db#(env_config)::set(this,"*","env_config",env_cfg);
	env_h=env::type_id::create("env_h",this);
	
endfunction

function void test::end_of_elaboration_phase(uvm_phase phase);
	uvm_top.print_topology;
endfunction

// **********************************************************************************

class single_test extends test;
	`uvm_component_utils(single_test)

	single_src_seqs seqs;

	extern function new(string name="single_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function single_test::new(string name="single_test",uvm_component parent);
	super.new(name,parent);
endfunction

function void single_test::build_phase(uvm_phase phase);
	super.build_phase(phase);	
endfunction

task single_test::run_phase(uvm_phase phase);
	//super.run_phase(phase);
	seqs=single_src_seqs::type_id::create("seqs");
	phase.raise_objection(this);
	$display("Check 1");
	seqs.start(env_h.src_top.agnth.seqr);
	$display("Check 2");
#100;

	phase.drop_objection(this);
endtask
// ***********************************************************************************
class multiple_test extends test;
	`uvm_component_utils(multiple_test)

	multiple_src_seqs seqs;

	extern function new(string name="multiple_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function multiple_test::new(string name="multiple_test",uvm_component parent);
	super.new(name,parent);
endfunction

function void multiple_test::build_phase(uvm_phase phase);
	super.build_phase(phase);
	seqs=multiple_src_seqs::type_id::create("seqs");
endfunction

task multiple_test::run_phase(uvm_phase phase);
	super.run_phase(phase);
	phase.raise_objection(this);
	seqs.start(env_h.src_top.agnth.seqr);
	phase.drop_objection(this);
endtask

// ***********************************************************************************

