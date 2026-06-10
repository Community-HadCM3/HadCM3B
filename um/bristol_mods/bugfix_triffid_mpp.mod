*ID BFIXTRIFF
*/
*/  If running TRIFFID in MPP mode and with a continental configuration
*/  very different to present, it is possible that TRIFFID will fail
*/  to updates. This happens if the first domain (pe0) contains no land.
*/  This results in the TRIFFID switches not being set in the dump files
*/  (integer header 22 and 23).
*/
*/  Solution is to make sure these are set always. I do this in a
*/  slightly unconventional way by creating a new submroutine at
*/  the end on INITIAL1
*/
*DECLARE INITIAL1
*I ABX1F404.239
          CALL INIT_TRIFFHD(A_LEN_INTHD,A_SPDUM(A_IXDUM(2)),
     &                      TRIFFID_PERIOD)
*I INITIAL1.582

      SUBROUTINE INIT_TRIFFHD(A_LEN_INTHD,A_INTHD,TRIFFID_PERIOD)
C
*CALL C_MDI
C
      INTEGER A_LEN_INTHD,TRIFFID_PERIOD
      INTEGER A_INTHD(A_LEN_INTHD)
C
      IF (A_INTHD(22).eq.IMDI) THEN
         WRITE(6,*)'RESETTING TRIFFID HDR to TRIFF PERIOD ',A_LEN_INTHD
         A_INTHD(22)=TRIFFID_PERIOD
         A_INTHD(23)=0
      END IF

C
      RETURN
      END
