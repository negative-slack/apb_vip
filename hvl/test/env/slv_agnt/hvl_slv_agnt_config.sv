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

  apb_mem_t slv_mem[0:(2**10)*`__SLAVE_MEMORY_SIZE_IN_KB__];
  apb_mem_t slv_mem[longint];

  extern function new(string name = "hvl_slv_agnt_config");
  extern task slv_mem_task(apb_addr_t slv_addr, apb_data_t data);

endclass : hvl_slv_agnt_config

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function void hvl_slv_agnt_config::new(string name = "hvl_slv_agnt_config");
  super.new(name);
endfunction : new

task hvl_slv_agnt_config::slv_mem_task(apb_addr_t slv_addr, apb_data_t data);
  slv_mem[slv_addr] = data;
endtask : slv_mem_task
`endif
