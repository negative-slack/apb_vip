`ifndef __HVL_MST_AGNT_CONFIG__
`define __HVL_MST_AGNT_CONFIG__ 

class hvl_mst_agnt_config extends uvm_object;

  uvm_active_passive_enum is_active = UVM_ACTIVE;

  int num_slaves;
  bit has_coverage;
  apb_addr_t paddr;

  bit [`__MEMORY_WIDTH__-1:0] mst_mem[(`__SLAVE_MEMORY_SIZE_IN_KB__+`__SLAVE_MEMORY__GAP__)*num_slaves:0];

  //Variable : mst_min_addr_range_arr
  //An associative array used to store the min address ranges of every slave
  //Index - type    - int
  //        stores  - slave number
  //Value - stores the minimum address range of that slave.
  apb_addr_t mst_min_addr_range_arr[int];

  //Variable : mst_max_addr_range_arr
  //An associative array used to store the max address ranges of every slave
  //Index - type    - int
  //        stores  - slave number
  //Value - stores the maximum address range of that slave.
  apb_addr_t mst_max_addr_range_arr[int];

  `uvm_object_utils_begin(hvl_mst_agnt_config)
    `uvm_field_int(num_slaves, UVM_ALL_ON)
    `uvm_field_int(has_coverage, UVM_ALL_ON)
    `uvm_field_int(paddr, UVM_ALL_ON)
    `uvm_field_int(mst_min_addr_range_array, UVM_ALL_ON)
    `uvm_field_int(mst_max_addr_range_array, UVM_ALL_ON)
  `uvm_object_utils_end

  extern function new(string name = "hvl_mst_agnt_config");
  extern function void mst_min_addr_range(int slv_num, apb_addr_t slv_min_addr_range);
  extern function void mst_max_addr_range(int slv_num, apb_addr_t slv_max_addr_range);

endclass : hvl_mst_agnt_config

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function void hvl_mst_agnt_config::new(string name = "hvl_mst_agnet_config");
  super.new(name);
endfunction : new

//--------------------------------------------------------------------------------------------
// Function   : mst_min_addr_range
// Description : to store the minimum address ranges of the slaves in the array
// Parameters :
//              slv_number            - int
//              slv_min_address_range - bit [31:0]
//--------------------------------------------------------------------------------------------
function void hvl_mst_agnt_config::mst_min_addr_range(int slv_num, apb_addr_t slv_min_addr_range);
  mst_min_addr_range_array[slv_num] = slv_min_address_range;
endfunction : mst_min_addr_range

//--------------------------------------------------------------------------------------------
// Function   : mst_max_addr_range
// Description : to store the maximum address ranges of the slaves in the array
// Parameters :
//              slv_number            - int
//              slv_max_address_range - bit [31:0]
//--------------------------------------------------------------------------------------------
function void hvl_mst_agnt_config::mst_max_addr_range(int slv_num, apb_addr_t slv_max_addr_range);
  mst_max_addr_range_array[slv_num] = slv_max_address_range;
endfunction : mst_max_addr_range

`endif
