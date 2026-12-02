`ifndef __HDL_MST_MON_BFM__
`define __HDL_MST_MON_BFM__ 

interface hdl_mst_mon_bfm
  import apb_vip_pkg::*;
(
    input bit PCLK,    // system clk
    input bit PRESETn, // system reset negative

    input bit PREADY,
    input apb_data_t PRDATA,
    input bit PSLVERR,

    input apb_pselx_t PSELX,  // slave select, when asserted indicates the start of the transaction
    input bit PENABLE,  // low indicates the first cycle of the transaction (setup state)
    input apb_addr_t PADDR,  // address to write to or read from
    input bit PWRITE,  // 0: read, 1: write
    input apb_pprot_t PPROT,  // protection type of the transaction

    input apb_data_t PWDATA,  // write data value
    input apb_strb_t PSTRB  // write strobe; indicates which byte lane to update during a write transaction (16 diff choice)

);

  //////////////////////////////////////////////////////////////////////////////
  // Variable: a hvl_mst_mon_proxy_hndl
  // Description : Creating the handle for the hvl_mst_mon_proxy
  hvl_mst_mon_proxy hvl_mst_mon_proxy_hndl;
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

  //////////////////////////////////////////////////////////////////////////////
  // Task : sample_signals
  // Description : This task is used to sample the signals of the interface and store them in the transaction structure
  //               The task will wait until a slave is selected and the transaction is in the access state, 
  //               then it will sample the signals and store them in the transaction structure
  //               The task will also count the number of wait states and store it in the transaction structure
  //////////////////////////////////////////////////////////////////////////////
  task sample_signals(output tnx_struct req);
    @(negedge PCLK);

    while (($countones(
        PSELX
    ) != 1)  // NO SLAVE IS SELECTED
    || (PENABLE != 1'b1)  // NOT EVEN IN THE ACCESS STATE 
    || (PREADY != 1'b1)) // WE ARE IN THE ACCESS STATE, IS PREADY HIGH ?
    begin
      @(negedge PCLK);
      // req.num_of_wait_states++; // why i am incrementing the here if i already have it incremented in the hdl dri bfm ? 
    end

    `uvm_info(get_full_name(), $sformat(
              "PSELX = %0b, PENABLE = %0b, PREADY = %0b", req.pselx, req.penable, req.pready),
              UVM_MEDIUM);
    req.pselx   = PSELX;

    req.paddr   = PADDR;
    req.pwrite  = PWRITE;
    req.pprot   = PPROT;
    req.pslverr = PSLVERR;

    if (PWRITE == WRITE) begin
      req.pwdata = PWDATA;  // only sample the write data if it is a write transaction
      req.pstrb  = PSTRB;  // only sample the write strobe if it is a write transaction
    end else begin
      req.rdata = PRDATA;  // only sample the read data if it is a read transaction
    end

    `uvm_info(get_full_name(), $sformatf("Sampled transaction: %0p", req), UVM_MEDIUM);

  endtask : sample_signals

endinterface : hdl_mst_mon_bfm

`endif
