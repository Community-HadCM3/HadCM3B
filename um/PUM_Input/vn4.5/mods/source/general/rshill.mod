*IDENT RSHILL
*/
*/ initialise odout in copya2o to stop spurrious
*/ values causing floating point overflows
*/
*DECLARE COPYA2O1
*I COPYA2O1.52
       DO J = 1,JMAX
          DO I = 1,IMAX
             ODOUT(I,J) = 0.0
          ENDDO
       ENDDO
*DECLARE ROWCALC
*I ORH1F305.2170
     &,KMT,KMTP
*I OLA3F403.227
       IF (KMTP(I).GT.0.1) THEN
*I OOM1F405.603
       ELSE
          htnp(I)=0.0
          pmep(I)=0.0
       ENDIF
*DECLARE FORTXD1
*I FORTXD1.261
     &,KMT,KMTP
*I FORTXD1.287
       REAL KMT(IMT), KMTP(IMT)
*I FORTXD1.302
       IF (KMT(I).GT.0.1) THEN
*I FORTXD1.304
       ELSE
          htn_um(I)=0.0
          pme_um(I)=0.0
       ENDIF
