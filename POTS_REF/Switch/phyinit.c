int main (void)
 {
  int phyadd; 
  int phyid1 = 0; 
  int phyid2 = 0; 
  np_tse_mac* pmac; 
  
  pmac = (np_tse_mac*) TSE_MAC_BASE; // Find phyid...assuming it's National's PHY....for now. 
  for( phyadd = 0x00; phyadd < 0xff; phyadd++ ) 
  { 
     IOWR(&pmac->MDIO_ADDR0, 0, phyadd); 
     phyid1 = IORD(&pmac->mdio0.PHY_ID1, 0); 
     phyid2 = IORD(&pmac->mdio0.PHY_ID2, 0); 
     
     if( phyid1 != phyid2 ) 
     { 
        printf("\n\n\nPHY INFO: [phyid] 0x%x %x %x\n", phyadd, phyid1, phyid2); 
        phyadd = 0xff; 
     } 
  } 
  
  // Issue a PHY reset. 
  
  IOWR(&pmac->mdio0.CONTROL, 0, PCS_CTL_an_enable | PCS_CTL_sw_reset); 
  
  if( ( ( IORD(&pmac->mdio0.CONTROL,0) & PCS_CTL_rx_slpbk) != 0 ) || ( ( IORD(&pmac->mdio0.STATUS,0) & PCS_ST_an_done) == 0) ) 
  { 
  
     IOWR(&pmac->mdio0.CONTROL, 0, PCS_CTL_an_enable | PCS_CTL_sw_reset); 
     printf( "PHY INFO: Issuing PHY Reset\n" ); 
  } 
  
  //Holding pattern until autonegotiation completes. 
  
  if(( IORD( &pmac->mdio0.STATUS, 0 ) & PCS_ST_an_done ) == 0 ) 
  { 
     printf( "PHY INFO: waiting on PHY link...\n" ); 
     while(( IORD( &pmac->mdio0.STATUS, 0 ) & PCS_ST_an_done ) == 0 ) 
     { 
        usleep(10); 
        printf( "while!\n" ); 
     } 
     
     printf( "PHY INFO: PHY link detected, allowing network to start.\n\n\n\n" ); 
  } 
  
  while(1); 
  return( 0 ); 
}

