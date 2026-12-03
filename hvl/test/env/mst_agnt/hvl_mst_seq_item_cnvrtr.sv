`ifndef __HVL_MST_SEQ_ITEM_CNVRTR_SV__
`define __HVL_MST_SEQ_ITEM_CNVRTR_SV__ 

class hvl_mst_seq_item_cnvrtr extends uvm_object;

  tnx_struct tnx_struct_h;

  `uvm_object_utils(hvl_mst_seq_item_cnvrtr)

  extern function new(string name = "hvl_mst_seq_item_cnvrtr");
  extern function void from_class(input hvl_mst_tnx i_conv, output tnx_struct o_conv);
  extern function void to_class(input tnx_struct i_conv, output hvl_mst_tnx o_conv);

endclass : hvl_mst_seq_item_cnvrtr

//////////////////////////////////////////////////////////////////////////////
// Method name : new 
// Description : constructor 
//////////////////////////////////////////////////////////////////////////////
function hvl_mst_seq_item_cnvrtr::new(string name = "hvl_mst_seq_item_cnvrtr");
  super.new(name);
endfunction : new

function void hvl_mst_seq_item_cnvrtr::from_class(input hvl_mst_tnx i_conv,
                                                  output tnx_struct o_conv);
  o_conv.pselx = i_conv.pselx;

  o_conv.paddr = i_conv.paddr;
  o_conv.pwrite = i_conv.pwrite;
  o_conv.pprot = i_conv.pprot;

  o_conv.pwdata = i_conv.pwdata;
  o_conv.pstrb = i_conv.pstrb;

  o_conv.prdata = i_conv.prdata;
  o_conv.pslverr = i_conv.pslverr;

  o_conv.num_of_wait_states = i_conv.num_of_wait_states;

endfunction : from_class

function void hvl_mst_seq_item_cnvrtr::to_class(input tnx_struct i_conv, output hvl_mst_tnx o_conv);
  o_conv.pselx = i_conv.pselx;

  o_conv.paddr = i_conv.paddr;
  o_conv.pwrite = i_conv.pwrite;
  o_conv.pprot = i_conv.pprot;

  o_conv.pwdata = i_conv.pwdata;
  o_conv.pstrb = i_conv.pstrb;

  o_conv.prdata = i_conv.prdata;
  o_conv.pslverr = i_conv.pslverr;

  o_conv.num_of_wait_states = i_conv.num_of_wait_states;
endfunction : to_class

`endif
