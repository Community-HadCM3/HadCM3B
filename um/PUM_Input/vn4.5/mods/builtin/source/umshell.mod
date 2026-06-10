*ID PXUMSHEL
*/
*/ Mainly code re-ordering for SGI
*/
*DECLARE UMSHELL1
*D GBC0F403.9
*IF DEF,SGI
      integer sect_err, rnl_err
      integer (kind=4) um_rnl_skip
*ELSE
      integer sect_err, rnl_err, um_rnl_skip
*ENDIF
*/
*I GPB3F403.192
*IF -DEF,SGI
*D GSM1F401.24
*I GRR2F305.297
*ENDIF
*/
*I GPB0F305.163
! Start timer
      CALL TIMER('UM_SHELL',1)
*IF DEF,SGI
!   Open file for UNIT 5 before initialisation of model. All runtime
!   control variables subsequently read in from UNIT 5 by namelist.
      CALL GET_FILE(5,FILENAME,80,ICODE)
      OPEN(5,FILE=FILENAME,IOSTAT=ISTATUS)
      IF(ISTATUS.NE.0) THEN
        ICODE=500
        WRITE(6,*) ' ERROR OPENING FILE ON UNIT 5'
        WRITE(6,*) ' FILENAME =',FILENAME
        WRITE(6,*) ' IOSTAT =',ISTATUS
        GOTO 999
      END IF

CL------------------------------------------------------------------
CL 0.1 Get submodel/internal model components of model run.
CL
      ICODE=0
      CALL UM_Submodel_Init(ICODE)
*ENDIF
