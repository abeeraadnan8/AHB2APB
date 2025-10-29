  interface ahb_intf (input HCLK, HRESET); 
  bit [31:0] HADDR;
  bit          HWRITE;
  bit   [ 1:0] HTRANS;
  bit   [ 2:0] HSIZE ;
  bit   [ 2:0] HBURST;
  bit   [ 3:0] HPROT ;
  logic [63:0] HWDATA;
  logic [63:0] HRDATA;
  bit          HREADY;
  bit          HRESP ;
endinterface 