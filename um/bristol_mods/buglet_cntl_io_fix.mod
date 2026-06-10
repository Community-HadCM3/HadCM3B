*ID BUG_CNTLIO
*/
*/  The loader is reporting a warning such that CNTL_IO is too small
*/  No idea whether this is a real problem or not but lets add some
*/  extra variables to ensure that the warning disappears
*/
*DECLARE CNTL_IO
*D CNTL_IO.18
      REAL RDUM1,RDUM2
      COMMON / CNTL_IO / UM_SECTOR_SIZE, RDUM1, RDUM2
