`ifndef __HVL_MST_VSEQR__
`define __HVL_MST_VSEQR__ 

class hvl_mst_vseqr extends uvm_sequencer;

  //////////////////////////////////////////////////////////////////////////////
  // Declaration of component utils to register with factory 
  //////////////////////////////////////////////////////////////////////////////
  `uvm_component_utils(hvl_mst_vseqr);

  extern function new(string name = "hvl_mst_vseqr", uvm_component parent);
  extern virtual function void build_phase(uvm_phase phase);
  extern virtual function void connect_phase(uvm_phase phase);

endclass : hvl_mst_vseqr

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function hvl_mst_vseqr::new(string name = "hvl_mst_vseqr", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

function void hvl_mst_vseqr::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

function void hvl_mst_vseqr::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase

`endif
