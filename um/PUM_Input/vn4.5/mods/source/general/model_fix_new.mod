*ID MODELFIX
*/
*/ Delete barrier call in TIMER3A routine, can get deadlock otherwise.
*/
*DECLARE TIMER3A
*D GPB8F405.15
C   Skipping sync
C        CALL GC_GSYNC(nproc,info)
*/
*/ Initialise O_ATMCO2 array correctly
*/
*DECLARE SWAPA2O2
*D CCN1F405.160
*I GRR0F403.229
      DO I=1,CO2_DIMA
      O_ATMCO2(I) = RMDI
      ENDDO ! I
*/
*/ This code will work on any MPP machine, therefore change
*/ *IF  DEF,MPP,AND,DEF,T3E to *IF  DEF,MPP.
*/
*DECLARE SWPLND1A
*D SWPLND1A.3
*IF  DEF,MPP
*/
*DECLARE INTFCTL1
*/ fix compiler version 8 problem for the coupled model
*D UDG1F305.178
*D GMB1F405.154
*I GMB1F405.146
      INTEGER J
*/
