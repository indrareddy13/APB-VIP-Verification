class sb extends uvm_scoreboard;
	`uvm_component_utils(sb)

	//Transaction handles

	//Analysis ports from monitors

	//covergroup

	

		
	extern function new(string name="sb",uvm_component parent);
	//extern task run_phase(uvm_phase phase);
endclass

function sb::new(string name="sb",uvm_component parent);
	super.new(name,parent);
endfunction


