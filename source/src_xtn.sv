class src_xtn extends uvm_sequence_item;

	`uvm_object_utils(src_xtn)

    	bit psel;
    	bit penable;
    	rand bit[31:0] paddr;
    	rand bit pwrite;
    	rand bit [31:0] pwdata;
    	//bit [2:0]   pprot;
    	//bit [3:0]   pstrb;
    	bit[31:0] prdata;
    	bit pready;
    	bit pslverr;

	extern function new(string name="src_xtn");
	extern function void do_print(uvm_printer printer);
endclass

function src_xtn::new(string name="src_xtn");
	super.new(name);
endfunction

function void src_xtn::do_print (uvm_printer printer);
	printer.print_field("paddr",this.paddr,32,UVM_HEX);
	printer.print_field("pwdata",this.pwdata,32,UVM_HEX);
	printer.print_field("psel",this.psel,1,UVM_HEX);
	printer.print_field("penable",this.penable,1,UVM_HEX);
	printer.print_field("pwrite",this.pwrite,1,UVM_HEX);
	printer.print_field("prdata",this.prdata,32,UVM_HEX);
	printer.print_field("pready",this.pready,1,UVM_HEX);
	printer.print_field("pslverr",this.pslverr,1,UVM_HEX);
endfunction
