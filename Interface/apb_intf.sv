interface apb_intf(input PCLK, PCLKen, PRESETn);
  bit [31:0] PADDR;      
  bit        PSEL;       
  bit        PENABLE;
  bit [2:0]  PPROT;
  bit [3:0]  PSTRB;    
  bit        PWRITE;     
  bit [31:0] PWDATA;     
  bit [31:0] PRDATA;     
  bit        PREADY;     
  bit        PSLVERR; 

endinterface