`ifndef __HVL_SLV_TNX__
`define __HVL_SLV_TNX__ 

class hvl_slv_tnx extends uvm_sequence_item;

  apb_pselx_t pselx;

  apb_addr_t paddr;
  pwrite_enum pwrite;
  rand pprot_enum pprot;
  apb_data_t pwdata;
  apb_strb_t pstrb;

  rand apb_data_t prdata;
  bit pready;
  rand pslverr_enum pslverr;

  rand int num_of_wait_states;

  constraint pslverr_c {
    pslverr dist {
      pslverr_enum'(OKAY)   :/ 95,
      pslverr_enum'(SLVERR) :/ 5
    };
  }

  constraint num_of_wait_states_c {num_of_wait_states inside {[0 : 10]};}

  extern function new(string name = "hvl_slv_tnx");
endclass : hvl_slv_tnx

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function hvl_slv_tnx::new(string name = "hvl_slv_tnx");
  super.new(name);
endfunction : new
`endif
