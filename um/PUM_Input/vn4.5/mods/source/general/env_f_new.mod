*ID ENVFMOD
*/
*/ Fortran mod to copy all of processor 0's environment variables
*/ to all other processors. Also separate C mod needed.
*/
*DECLARE UMSHELL1
*I GSS1F305.862
      CHARACTER*1024 ENVVAR
      INTEGER LENIN,LENOUT,INFO
*I GSS1F305.867
      CALL GC_INIT(' ',mype,nproc_max)
      IF (nproc_max .LT. 0) THEN
        WRITE(6,*) 'Parallel initialisation failed'
        GOTO 999
      ENDIF
C
      ICODE=0
      LENIN=1024
      DO WHILE (ICODE.GE.0)
         IF (MYPE.EQ.0) THEN
C           Get next environment variable
            CALL GET_ENV_VAR(ENVVAR,LENIN,LENOUT,ICODE)
         ENDIF
C        Broadcast return value
         CALL GC_IBCAST(11,1,0,NPROC_MAX,INFO,ICODE)
         IF (ICODE.EQ.0) THEN
C           Broadcast LENOUT
            CALL GC_IBCAST(12,1,0,NPROC_MAX,INFO,LENOUT)
C           Broadcast environment variable
            CALL GC_CBCAST(13,LENOUT,0,NPROC_MAX,INFO,ENVVAR)
C           Put variable into environment
            CALL PUT_ENV_VAR(ENVVAR,LENOUT,INFO)
         ENDIF
      ENDDO
*D GPB0F402.396,GPB0F305.157
*D GPB0F305.160
