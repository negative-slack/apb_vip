`ifndef __HVL_MST_CVG__
`define __HVL_MST_CVG__ 

class hvl_mst_cvg extends uvm_subscriber #(hvl_mst_tnx);

  `uvm_component_utils(hvl_mst_cvg);

  //////////////////////////////////////////////////////////////////////////////
  // Variable : hvl_mst_agnt_config_hndl
  // Description : Handle to the class hvl_mst_agnt_config
  hvl_mst_agnt_config hvl_mst_agnt_config_hndl;
  //////////////////////////////////////////////////////////////////////////////

  extern function new(string name = "hvl_mst_cvg", uvm_component parent);

endclass
`endif
