`ifndef __HVL_MST_TNX__
`define __HVL_MST_TNX__ 

import apb_vip_pkg::*;

class hvl_mst_tnx extends uvm_sequence_item;

  rand apb_pselx_t pselx;

  rand apb_addr_t paddr;
  rand pwrite_enum pwrite;
  rand pprot_enum pprot;
  rand apb_data_t pwdata;
  rand apb_strb_t pstrb;

  apb_data_t prdata;
  bit pready;
  pslverr_enum pslverr;

  `uvm_object_utils_begin(hvl_mst_tnx)
    `uvm_field_int(pselx, UVM_ALL_ON)

    `uvm_field_int(paddr, UVM_ALL_ON)
    `uvm_field_enum(pwrite_enum, pwrite, UVM_ALL_ON)
    `uvm_field_int(pwdata, UVM_ALL_ON)
    `uvm_field_int(pstrb, UVM_ALL_ON)
    `uvm_field_enum(pprot_enum, pprot, UVM_ALL_ON)

    `uvm_field_int(pready, UVM_ALL_ON)
    `uvm_field_int(prdata, UVM_ALL_ON)
    `uvm_field_enum(pslverr_enum, pslverr, UVM_ALL_ON)
  `uvm_object_utils_end

  // Handle to the class hvl_mst_agnt_config
  hvl_mst_agnt_config hvl_mst_agnt_cfg_hndl;

  extern function new(string name = "hvl_mst_tnx");
  extern function post_randomize();

  constraint pselx_c {$countones(pselx) == 1;}

  // Addresses are aligned to 4 bytes, hence the last two bits of the address should be 0
  constraint paddr_c1 {paddr % 4 == 0;}
  // constraint paddr_c1 {paddr[1:0] == 2'b00;}

  constraint paddr_c2 {
    foreach (pselx[i]) {
      if (pselx[i]) {
        paddr inside {[hvl_mst_agent_cfg_h.mst_min_addr_range_array[i]:hvl_mst_agent_cfg_h.mst_max_addr_range_array[i]]};
      }
    }
  }

  // constraint to distribute the pwrite 
  constraint pwrite_c {
    pwrite dist {
      0 :/ 50,  // read
      1 :/ 50  // write
    };
  }

  // constraint to set pwdata to 0 if it is a read operation
  constraint pwdata_c1 {(pwrite == pwrite_enum::READ) -> (pwdata == '0);}

  // constraint to set pwdata to non-zero if it is a write operation
  constraint pwdata_c2 {
    (pwrite == pwrite_enum::WRITE) -> {
      foreach (pstrb[i]) {if (pstrb[i]) pwdata[8*i+:8] != 0;}
    }
  }

  // constraint to set pstrb to 0 if it is a read operation
  constraint pstrb_c1 {(pwrite == pwrite_enum::READ) -> (pstrb == '0);}

  constraint pstrb_c2 {
    (pwrite == pwrite_enum::WRITE) ->
    ($countones(
        pstrb
    ) dist {
      (4'b0001, 4'b0010, 4'b0100, 4'b1000) :/ 25,
      (4'b1100, 4'b1001, 4'b1010, 4'b0110, 4'b0101, 4'b0011) :/ 25,
      (4'b1110, 4'b1101, 4'b1011, 4'b0111) :/ 25,
      4'b1111 :/ 25

      // 1 :/ 25,
      // 2 :/ 25,
      // 3 :/ 25,
      // 4 :/ 25
    });
  }


endclass : hvl_mst_tnx

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function hvl_mst_tnx::new(string name = "hvl_mst_tnx");
  super.new(name);
endfunction : new

// function void hvl_mst_tnx::post_randomize();
//   int index;

//   // to determine which bit is high in pselx, which is the slave number ? 
//   for (int i = 0; i < `__NUM_OF_SLAVES__; i++) begin
//     if (pselx[i]) begin
//       index = i;
//     end
//   end

//   // Randmoly chosing paddr value between a given range
//   if (!std::randomize(
//           paddr
//       ) with {
//         paddr inside {[hvl_mst_agent_cfg_h.mst_min_addr_range_array[index]:
//                                                    hvl_mst_agent_cfg_h.mst_max_addr_range_array[index]]};
//         paddr % 4 == 0;
//       }) begin
//     `uvm_fatal(get_full_name(), $sformatf("Randomization failed for paddr with the given range for slave %0d", index));
//   end

// endfunction : post_randomize

`endif
