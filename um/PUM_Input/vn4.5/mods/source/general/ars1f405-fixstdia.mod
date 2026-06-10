*ID ARS1F405
*/   New diagnostic w**2 from section 15.
*/
*//
*//Built by  R Stratton (hadas) on Fri Jan 16 08:50:15 GMT 1998
*//
*//--------------
*DECLARE DYNDIA1A
*//--------------
*I ARS1F404.8
!LL  4.5  15/01/98 : Add w**2 as 242 R. A. Stratton
*D ARS1F404.12
     &     WV_IND,QU_IND,QV_IND,QW_IND,UZ_IND,VZ_IND,W2_IND,
*D ARS1F404.14
     &     Z_P,UZ_P,VZ_P,M_TORQUE,W2_P,
*D ARS1F404.16
     &     Z_P_LEVS,UZ_P_LEVS,VZ_P_LEVS,W2_P_LEVS,
*D ARS1F404.17
     &     QWQ_P,QHEAVY_P,QTOTAL_KE,QZ_P,QUZ_P,QVZ_P,Q_MT,QW2_P,
     &     Z_REF,
*I ARS1F404.18
     *, W2_P_LEVS          !IN    NO OF LEVS ON WHICH TO INTERP W2_P
*I ARS1F404.27
     *, W2_IND(W2_P_LEVS)   !IN  index for pressure levels in w2
*I ARS1F404.34
     &,QW2_P            ! IN     "      "   "  w2 on pressure levels
*I ARS1F404.35
     *,W2_P(U_FIELD,W2_P_LEVS)     ! w2 on pressure levels, wind grid
*I DYNDIA1A.705
             ENDDO
           ENDDO
        ENDIF

! Item 242 w**2 on pressure levels added later

        IF (QW2_P) THEN
           do K=1,W2_P_LEVS
             DO I=1,U_FIELD
               W2_P(I,K) = W_P(I,W2_IND(K))*W_P(I,W2_IND(K))
*//
*//Built by  R Stratton (hadas) on Fri Jan 16 08:50:17 GMT 1998
*//
*//--------------
*DECLARE ST_DIA11
*//--------------
*I GDR3F404.3
!LL   4.5 15/01/98 : Add new diag w**2 R A Stratton.
*D ARS1F404.193
     &       ,Z_P_LEVS,UZ_P_LEVS,VZ_P_LEVS,W2_P_LEVS
*D ARS1F404.195
     &        PT238,PT239,PT240,PT241,PT242
*D ARS1F404.197
     &  UZ_IND(NUM_STASH_LEVELSDA*2),VZ_IND(NUM_STASH_LEVELSDA*2),
     &  W2_IND(NUM_STASH_LEVELSDA)
*I ST_DIA11.521
!L----Check W2 requested at same time as  W ----------------------------
*I ST_DIA11.522
      IF (SF(242,15)) THEN
       W2_P_LEVS=1
       IF (.NOT.SF(222,15)) THEN
         CMESSAGE='ST_DIAG1 : W2 error W must be requested'
         ICODE=1
         GOTO 999
       ELSE
         ISL=STINDEX(1,242,15,im_index)
         IF(ISL.GT.0) THEN
            NI=-STLIST(10,ISL)
            W2_P_LEVS=STASH_LEVELS(1,NI)
      Call level_indices(STASH_LEVELS(1,NI),
     $     W_P_LEVS,W_PRESS,W2_IND)
         END IF
       END IF
      END IF

*I ARS1F404.316
      PT242=SI(242,15,im_index)
*D ARS1F404.318
     &     WV_IND,QU_IND,QV_IND,QW_IND,UZ_IND,VZ_IND,W2_IND,
*D ARS1F404.321
     &      STASHWORK(PT241),STASHWORK(PT242),
*I ARS1F404.322
     &     W2_P_LEVS,
*D ARS1F404.324
     &      SF(240,15),SF(241,15),SF(242,15),
*//
*//Built by  R Stratton (hadas) on Fri Jan 16 08:50:18 GMT 1998
*//
*//--------------
*DECLARE ST_MEAN1
*//--------------
*I GDR3F404.7
!LL   4.5   15/01/98 : Added to arguement list for DYN_DIAG R A Stratton
*D ARS1F404.331
     &       ,HEAVY_P_LEVS,Z_P_LEVS,UZ_P_LEVS,VZ_P_LEVS,W2_P_LEVS
*D ARS1F404.332
     *        WV_IND,QU_IND,QV_IND,QW_IND,H2_IND,UZ_IND,VZ_IND,W2_IND
*I ARS1F404.337
      W2_P_LEVS=1
*D ARS1F404.340
     &     WU_IND,WV_IND,QU_IND,QV_IND,QW_IND,UZ_IND,VZ_IND,W2_IND,
*D ARS1F404.342
     &     STASHWORK,STASHWORK,
*I ARS1F404.343
     &     W2_P_LEVS,
*D MC110693.22
     &  .FALSE.,.FALSE.,.FALSE.,.FALSE.,.FALSE.,
*//
*//Built by  R Stratton (hadas) on Fri Jan 16 08:50:20 GMT 1998
*//
*//--------------
*DECLARE INITDIA1
*//--------------
*I ARS1F404.347
!LL  4.5  15/01/98 : Added 15242 w**2 R A Stratton.
*I INITDIA1.437
         ICODE=1
         GOTO 99
        ENDIF
      ENDIF

!   15,242  w2 on pressure levels
      ISL=STINDEX(1,242,15,im_index)
      IF(ISL.GT.0) THEN
        IF (STLIST(10,ISL).LT.0) THEN
          IF (STLIST(11,ISL).NE.2) THEN
            CMESSAGE='INITDIA: Level not pressure for W2'
            ICODE=1
            GOTO 99
          ELSE
            NI=-STLIST(10,ISL)
            NUM_LEVELS=STASH_LEVELS(1,NI)
            IF (NUM_LEVELS.LE.W_PLEV) THEN
              COUNT=0
              DO K=1,NUM_LEVELS
                DO I=1,W_PLEV
                  IF (STASH_LEVELS(K+1,NI).EQ.
     &                                 STASH_LEVELS(I+1,NI_W)) THEN
                    COUNT=COUNT+1
                  ENDIF
                ENDDO
              ENDDO
              IF (COUNT.NE.NUM_LEVELS) THEN
               CMESSAGE='INITDIA: W**2 must be on a subset of W levels'
               ICODE=1
               GOTO 99
              ENDIF
            ELSE
               CMESSAGE='INITDIA: W**2 must be on a subset of W levels'
              ICODE=1
              GOTO 99
            ENDIF
          ENDIF
        ELSE
         CMESSAGE='INITDIA: Level not a levels list for W2'
