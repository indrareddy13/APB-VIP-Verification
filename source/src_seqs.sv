class src_seqs extends uvm_sequence#(src_xtn);

	`uvm_object_utils(src_seqs)

	extern function new(string name="src_seqs");
endclass

function src_seqs::new(string name="src_seqs");
	super.new(name);
endfunction


// ************************************************************************

class single_src_seqs extends src_seqs;
	`uvm_object_utils(single_src_seqs)


	extern function new(string name="single_src_seqs");
	extern task body();
endclass

function single_src_seqs::new(string name="single_src_seqs");
	super.new(name);
endfunction

task single_src_seqs::body();
	begin
		req=src_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize());
		//`uvm_info("SRC_DRIVER",$sformatf("Printing from Source Sequence \n %s",req.sprint()),UVM_LOW)
		finish_item(req);
	end
endtask

// ************************************************************************

class multiple_src_seqs extends src_seqs;
	`uvm_object_utils(multiple_src_seqs)


	extern function new(string name="multiple_src_seqs");
	extern task body();
endclass

function multiple_src_seqs::new(string name="multiple_src_seqs");
	super.new(name);
endfunction

task multiple_src_seqs::body();
	repeat(10) begin
		req=src_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize());
		//`uvm_info("SRC_DRIVER",$sformatf("Printing from Source Sequence \n %s",req.sprint()),UVM_LOW)
		finish_item(req);
	end
endtask

// ************************************************************************

