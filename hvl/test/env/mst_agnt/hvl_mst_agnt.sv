`ifndef __HVL_MST_AGNT__
`define __HVL_MST_AGNT__ 


class hvl_mst_agnt extends uvm_agent;

  `uvm_component_utils(hvl_mst_agnt);

  //////////////////////////////////////////////////////////////////////////////
  // Variable : hvl_mst_agnt_config_hndl
  // Description : Handle to the class hvl_mst_agnt_config
  hvl_mst_agnt_config hvl_mst_agnt_config_hndl;
  //////////////////////////////////////////////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////
  // Variable : hvl_mst_seqr_hndl
  // Description : Handle to the class hvl_mst_seqr
  hvl_mst_seqr hvl_mst_seqr_hndl;
  //////////////////////////////////////////////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////
  // Variable : hvl_mst_dri_proxy_hndl
  // Description : Handle to the class hvl_mst_dri_proxy
  hvl_mst_dri_proxy hvl_mst_dri_proxy_hndl;
  //////////////////////////////////////////////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////
  // Variable : hvl_mst_mon_proxy_hndl
  // Description : Handle to the class hvl_mst_mon_proxy
  hvl_mst_mon_proxy hvl_mst_mon_proxy_hndl;
  //////////////////////////////////////////////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////
  // Variable : hvl_mst_cvg_hndl
  // Description : Handle to the class hvl_mst_cvg_hndl
  hvl_mst_cvg hvl_mst_cvg_hndl;
  //////////////////////////////////////////////////////////////////////////////

  extern function new(string name = "hvl_mst_agnt", uvm_component parent);

  extern function void build_phase(uvm_phase phase);

  extern function void connect_phase(uvm_phase phase);

endclass : hvl_mst_agnt

function hvl_mst_agnt::new(string name = "hvl_mst_agnt", uvm_component parent);
  super.new(name, parent);
endfunction : new

function void hvl_mst_agnt::build_phase(uvm_phase phase);
  super.build_phase(phase);

  if (!uvm_config_db#(hvl_mst_agnt_config)::get(
          this, "", "hvl_mst_agnt_config", hvl_mst_agnt_config_hndl
      )) begin
    `uvm_fatal("FATAL_MA_CANNOT_GET_HVL_MST_AGNT_CONFIG",
               "cannot get hvl_mst_agnt_config_hndl from uvm_config_db");
  end

  //////////////////////////////////////////////////////////////////////////////
  // Create the sequencer, driver and monitor proxy objects
  //////////////////////////////////////////////////////////////////////////////
  if (hvl_mst_agnt_config_hndl.is_active == UVM_ACTIVE) begin
    hvl_mst_seqr_hndl = hvl_mst_seqr::type_id::create("hvl_mst_seqr_hndl", this);
    hvl_mst_dri_proxy_hndl = hvl_mst_dri_proxy::type_id::create("hvl_mst_dri_proxy_hndl", this);
  end
  hvl_mst_mon_proxy_hndl = hvl_mst_mon_proxy::type_id::create("hvl_mst_mon_proxy_hndl", this);

  if (hvl_mst_agnt_config_hndl.has_coverage) begin
    hvl_mst_cvg_hndl = hvl_mst_cvg::type_id::create("hvl_mst_cvg_hndl", this);
  end

endfunction : build_phase


function void hvl_mst_agnt::connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  if (hvl_mst_agnt_config_hndl.is_active == UVM_ACTIVE) begin
    hvl_mst_dri_proxy_hndl.hvl_mst_agnt_cfg_hndl = hvl_mst_agnt_config_hndl;
    hvl_mst_seqr_hndl.hvl_mst_agnt_cfg_hndl = hvl_mst_agnt_config_hndl;
  end

  hvl_mst_dri_proxy_hndl.seq_item_port.connect(hvl_mst_seqr_hndl.seq_item_export);

endfunction : connect_phase




`endif
