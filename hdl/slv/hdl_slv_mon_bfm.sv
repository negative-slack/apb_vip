`ifndef __HDL_SLV_MON_BFM__
`define __HDL_SLV_MON_BFM__ 

interface hdl_slv_mon_bfm (
    input bit PCLK,    // system clk
    input bit PRESETn, // system reset negative

    // slv input signals
    input bit PREADY,
    input apb_data_t PRDATA,
    input bit PSLVERR,

    // mst input signals
    input apb_pselx_t PSELX,  // slave select, when asserted indicates the start of the transaction
    input bit PENABLE,  // low indicates the first cycle of the transaction (setup state)
    input apb_addr_t PADDR,  // address to write to or read from
    input bit PWRITE,  // 0: read, 1: write
    input apb_pprot_t PPROT,  // protection type of the transaction

    input apb_data_t PWDATA,  // write data value
    input apb_strb_t PSTRB  // write strobe; indicates which byte lane to update during a write transaction (16 diff choice)
);

  //////////////////////////////////////////////////////////////////////////////
  // Variable: a hvl_slv_mon_proxy_hndl
  // Description : Creating the handle for the hvl_slv_mon_proxy
  hvl_slv_mon_proxy hvl_slv_mon_proxy_hndl;
  //////////////////////////////////////////////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////
  // Method : mon_presetn
  // Description : mon the presetn signal to be low
  ////////////////////////////////////////////////////////////////////////////// 
  task mon_presetn();
    @(negedge PRESETn);
    `uvm_info(get_full_name(), "SYSTEM RESET ACTIVATED", UVM_MEDIUM);

    @(posedge PRESETn);
    `uvm_info(get_full_name(), "SYSTEM RESET DE-ACTIVATED", UVM_MEDIUM);
  endtask : mon_presetn

  task sample_signals(output tnx_struct req);
    @(negedge PCLK);

    while (($countones(
        PSELX
    ) != 1)  // NO SLAVE IS SELECTED
    || (PENABLE != 1'b1)  // NOT IN ACCESS STATE YET
    || (PREADY != 1'b1)) // PREADY IS NOT HIGH YET ! 
    begin
      @(negedge PCLK);
    end

    `uvm_info(get_full_name(), $sformat(
              "PSELX = %0b, PENABLE = %0b, PREADY = %0b", req.pselx, req.penable, req.pready),
              UVM_MEDIUM);

    req.PSELXx = PSELX;

    req.paddr  = PADDR;
    req.pwrite = PWRITE;
    req.pprot = PPROT;
    req.pslverr = PSLVERR;

    if (PWRITE == WRITE) begin
      req.pwdata = PWDATA;
      req.pstrb  = PSTRB;
    end else begin
      req.prdata  = PRDATA;
    end

  endtask : sample_signals

endinterface : hdl_slv_mon_bfm

`endif
