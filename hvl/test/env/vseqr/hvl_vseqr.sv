`ifndef __HVL_VSEQR__
`define __HVL_VSEQR__ 

class hvl_slv_vseqr extends uvm_sequencer #(uvm_sequence_item);

  //////////////////////////////////////////////////////////////////////////////
  // Declaration of component utils to register with factory 
  //////////////////////////////////////////////////////////////////////////////
  `uvm_component_utils(hvl_slv_vseqr);

  hvl_mst_seqr hvl_mst_seqr_hndl;
  hvl_slv_seqr hvl_slv_seqr_hndl;

  extern function new(string name = "hvl_vseqr", uvm_component parent = null);
  extern virtual function void build_phase(uvm_phase phase);

endclass : hvl_vseqr

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function hvl_slv_vseqr::new(string name = "hvl_vseqr", uvm_component parent = null);
  super.new(name, parent);
  hvl_slv_seqr_hndl = new[`__NUM_OF_SLAVES__];
endfunction : new

function void hvl_slv_vseqr::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

`endif
