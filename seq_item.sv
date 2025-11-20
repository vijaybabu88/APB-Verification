class apb_seq_item extends uvm_sequence_item;
		
		randc bit [7:0]pwdata;
		randc bit [7:0]paddr;
		bit psel,pen;
		bit pwrite;
		bit pready;
		bit [7:0]prdata;
		`uvm_object_utils_begin(apb_seq_item)
			`uvm_field_int(pwdata,UVM_ALL_ON|UVM_BIN);
			`uvm_field_int(paddr,UVM_ALL_ON|UVM_BIN);
			`uvm_field_int(psel,UVM_ALL_ON|UVM_BIN);
			`uvm_field_int(pen,UVM_ALL_ON|UVM_BIN);
			`uvm_field_int(pwrite,UVM_ALL_ON|UVM_BIN);
			`uvm_field_int(pready,UVM_ALL_ON|UVM_BIN);
			`uvm_field_int(prdata,UVM_ALL_ON|UVM_BIN);
		`uvm_object_utils_end
		function new(string name="apb_seq_item");
				super.new(name);
		endfunction
endclass

