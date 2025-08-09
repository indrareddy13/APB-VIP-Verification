//dst seqs

class dst_seqs extends uvm_sequence#(dst_xtn);

	`uvm_object_utils(dst_seqs)

	extern function new(string name="dst_seqs");
endclass

function dst_seqs::new(string name="dst_seqs");
	super.new(name);
endfunction

// ************************************************************************

class single_dst_seqs extends dst_seqs;
	`uvm_object_utils(single_dst_seqs)


	extern function new(string name="single_dst_seqs");
	//extern task body();
endclass

function single_dst_seqs::new(string name="single_dst_seqs");
	super.new(name);
endfunction

/*task single_dst_seqs::body();
	begin
		req=dst_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize());
		finish_item(req);
	end
endtask*/

// ************************************************************************

class multiple_dst_seqs extends dst_seqs;
	`uvm_object_utils(multiple_dst_seqs)


	extern function new(string name="multiple_dst_seqs");
	//extern task body();
endclass

function multiple_dst_seqs::new(string name="multiple_dst_seqs");
	super.new(name);
endfunction

/*task multiple_dst_seqs::body();
	repeat(10) begin
		req=dst_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize());
		finish_item(req);
	end
endtask*/

// ************************************************************************

