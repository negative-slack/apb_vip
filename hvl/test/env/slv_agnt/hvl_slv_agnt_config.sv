`ifndef __HVL_SLV_AGNT_CONFIG__
`define __HVL_SLV_AGNT_CONFIG__ 

class hvl_slv_agnt_config extends uvm_object;

  `uvm_object_utils(hvl_slv_agnt_config);

  uvm_active_passive_enum is_active = UVM_ACTIVE;

  bit slave_selected;
  bit has_coverage;

  apb_addr_t paddr;
  apb_addr_t slv_min_addr;
  apb_addr_t slv_max_addr;

  bit [`__MEMORY_WIDTH__-1:0] slv_mem[(`__SLAVE_MEMORY_SIZE_IN_KB__+`__SLAVE_MEMORY__GAP__):0];

  extern function new(string name = "hvl_slv_agnt_config");

endclass : hvl_slv_agnt_config

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function void hvl_slv_agnt_config::new(string name = "hvl_slv_agnt_config");
  super.new(name);
endfunction : new
`endif
