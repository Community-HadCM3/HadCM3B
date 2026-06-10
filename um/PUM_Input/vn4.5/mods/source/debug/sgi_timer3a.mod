*ID TIMERMOD
*/
*DECLARE TIMER3A
*I TIMER3A.172
      INTEGER*4 ISTAT,IUNIT
*D GPB8F405.15
C   Skipping sync
*I TIMER3A.185
      WRITE(6,*) 'SUBROUTINE ',section_name,action
      IUNIT=6
      CALL FLUSH(iunit,istat)
