*ID PXMEAND
*/
*/ Separates if tests into 2 bits in case
*/ MEAN_PERIOD*PLOTSELim(INDEXM,I_AO) = 0, in
*/ which case some machines give an error.
*/
*DECLARE MEANDIA2
*D GDR3F305.292,MEANDIA2.476
          IF (ARCHPPSELim(INDEXM,I_AO).EQ.1) THEN
            IF (PLOTSELim(INDEXM,I_AO).GE.1) THEN
              IF (MOD(STEP_DUMPS,MEAN_PERIOD*PLOTSELim(INDEXM,I_AO))
     &           .EQ.0) THEN
                WRITE(NFTPIPE,410) PPNAME   ! Archive and plot charts
              ELSE
                WRITE(NFTPIPE,420) PPNAME   ! Archive without plotting
              ENDIF
            ELSE
              WRITE(NFTPIPE,420) PPNAME     ! Archive without plotting
            ENDIF
          ELSE
            IF (PLOTSELim(INDEXM,I_AO).GE.1) THEN
              IF (MOD(STEP_DUMPS,MEAN_PERIOD*PLOTSELim(INDEXM,I_AO))
     &           .EQ.0) THEN
                WRITE(NFTPIPE,430) PPNAME   ! No archiving but plot
              ENDIF
            ENDIF
          ENDIF
