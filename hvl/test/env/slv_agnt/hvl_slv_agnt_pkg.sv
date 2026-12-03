`ifndef __HVL_SLV_AGNT_PKG__
`define __HVL_SLV_AGNT_PKG__ 

package hvl_slv_agnt_pkg;

  `include "uvm_macros.svh"
  import uvm_pkg::*;

  `include "hvl_slv_agnt_config.sv"
  `include "hvl_slv_tnx.sv"
  `include "hvl_slv_seq_item_cnvrtr.sv"
  `include "hvl_slv_adptr.sv"

  `include "hvl_slv_seqr.sv"
  `include "hvl_slv_dri_proxy.sv"
  `include "hvl_slv_mon_proxy.sv"
  `include "hvl_slv_cvg.sv"
  `include "hvl_slv_agnt.sv"

endpackage : hvl_slv_agnt_pkg


`endif
