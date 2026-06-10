*ID TQNLIST
*/
*/ ENABLE ENSEMBLE CONVECTION PARAMETERS
*/
*/ P O HOPCROFT 8-2017
*/
*/ ====================================================================
*/ MODS TO DECK < PARXS > FOLLOW ....
*/
*DECLARE PARXS
*/First delete the hard-coded values of QPIXS and THPIXS:
*D API2F400.447
*/ --------------------------------------------------------------------
*D API2F400.448
*/ --------------------------------------------------------------------
*D API2F400.449
*D API2F400.435,445
*/
*DECLARE XSBMIN
*D XSBMIN.3,5
*/
*/Define the common deck of variables to be perturbed.
*COMDECK CONVEC_ENS
C
      REAL QPIXS_DEEP,QPIXS_SHALLOW,QPIXS_MID
      REAL THPIXS_DEEP,THPIXS_SHALLOW,THPIXS_MID
      REAL XSBMIN,Z0FSEA,CAPE_TS,AENT_VAR
      REAL AMDET_FAC,R_DET,FCONV

       COMMON /COMMON_CONVEC_ENS/ QPIXS_DEEP,QPIXS_SHALLOW,
     + QPIXS_MID,THPIXS_DEEP,THPIXS_SHALLOW,THPIXS_MID,
     + XSBMIN,Z0FSEA,CAPE_TS,AENT_VAR,AMDET_FAC,R_DET,
     + FCONV
C
*/
*DECLARE CONVEC3C
*I CONVEC3C.802
*CALL CONVEC_ENS
C
c       WRITE(6,*) 'QPIXS_DEEP in convec3c:',QPIXS_DEEP
c       WRITE(6,*) 'QPIXS_SHALLOW in convec3c:',QPIXS_SHALLOW
c       WRITE(6,*) 'QPIXS_MID in convec3c:',QPIXS_MID
c       WRITE(6,*) 'XSBMIN in convec3c:',XSBMIN
c       WRITE(6,*) 'AENT_VAR in convec3c:',AENT_VAR

*D CONVEC3C.1313,1315
C         Replace original formulation with a variable version
C         that uses a scalar variable AENT_VAR [0-1]
C         AENT_VAR=0, recovers the original scheme.
C         AENT_VAR=1, gives increased entrainment with altitude.
          WORK2(I,11) =PM*(PM-AKM12(K_TEST+1)-BKM12(K_TEST+1)*
     *                WORK(I,18))/(WORK(I,18)*WORK(I,18))  ! EKP14
          WORK2(I,11) =(AENT_VAR/WORK(I,18))+
     *                 ((1.00-2.00*AENT_VAR))*WORK2(I,11)
          WORK2(I,11) =WORK2(I,11) *ENTCOEF * AEKP14 *FCONV
          IF(WORK2(I,11).LT.1E-5) WORK2(I,11)=1.0E-5

C
*D CONVEC3C.1316,1320
          WORK2(I,12) =  (AKM12(K_TEST+1)
     *                +BKM12(K_TEST+1)*WORK(I,18))*
     *                (AKM12(K_TEST+1)+BKM12(K_TEST+1)*
     *                WORK(I,18)-WORK2(I,9))/(WORK(I,18)*
     *                WORK(I,18))
          WORK2(I,12) =(AENT_VAR/WORK(I,18))+
     *                  ((1.00-2.00*AENT_VAR))*WORK2(I,12)
          WORK2(I,12) = WORK2(I,12) * ENTCOEF *AEKP34*FCONV
          IF(WORK2(I,12).LT.1E-5) WORK2(I,12)=1.0E-5
C
*/
*I CONVEC3C.790
      REAL RH(NP_FIELD,NLEV)      ! Local rel. humidity.
      REAL BUOYANCY_K(NP_FIELD)   ! Buoyancy field at level k
*/ --------------------------------------------------------------------
*I CONVEC3C.836
C	Add in a calculation of the local relative humidity
       DO I = 1,NPNTS
         RH(I,K) = Q(I,K)/QSE(I,K) * 100.
	 IF(RH(I,K).GT.100.0) RH(I,K) =100.0
	 IF(RH(I,K).LT.0.0) RH(I,K) =0.0
C	 WRITE(6,*) 'RH ',RH(I,K)
       END DO
*/ --------------------------------------------------------------------
*D AJX3F405.57
     &             DELTAK,BUOYANCY_K)
*/ --------------------------------------------------------------------
*D CONVEC3C.965
     *              DELEXKP1,recip_PSTAR,RH,L_SHALLOW)
*/ --------------------------------------------------------------------
*I CONVEC3C.1582

       BUOYANCY_K(I) = WORK(I,7)*(1.0 +
     *                            C_VIRTUAL * WORK(I,8))
     *               - WORK(I,1)*(1.0 +
     *                            C_VIRTUAL * WORK(I,3))
C
*/ --------------------------------------------------------------------
*/ --------------------------------------------------------------------
*DECLARE CONV23A
*D AJX3F405.26
     *                   DELTAK,BUOYANCY_K)
*I CONV23A.433
               REAL BUOYANCY_K(NPNTS)
*D AJX3F405.32
     &              UD_FACTOR,BUOYANCY_K)
*/ --------------------------------------------------------------------
*DECLARE PARCEL3C
*D  PARCEL3C.73
     &             ,BUOYANCY_K)
*I PARCEL3C.479
      REAL BUOYANCY_K(NPNTS)
      REAL XSBMIN_C(NPNTS)
*CALL CONVEC_ENS
      real XSBMIN_AD(NPNTS)
c
c      PARAMETER (R_DET=0.8)
c
*/ --------------------------------------------------------------------
*I PARCEL3C.499
C  Calculate XSBMIN_AD
C  ! This is from the UMv10/UKESMv0.6:
C  !  Use adaptive detrainment if ADAPTIVE ON flag is set to 1
C  !  making sure that adaptive min. buoyancy doesnt fall below 0.0
C  IF (ad_on  ==  1) THEN
C      WRITE(6,*) 'R_DET',R_DET
      XSBMIN_AD(I) = R_DET * BUOYANCY_K(I) + (1.00-R_DET)*RBUOY(I)
C      write(6,*) 'XSBMIN_AD(I) ',XSBMIN_AD(I)
      XSBMIN_AD(I) = MAX(XSBMIN_AD(I),0.0)
C  ELSE
C    xsbmin_ad(i) = xsbmin(i)
C  END IF
C
C  !  Set mask of points for forced detrainment
      BDETK(I) = RBUOY(I)  .LT.  XSBMIN_AD(I)
*/ --------------------------------------------------------------------
*DECLARE LAYCN3C
*D LAYCN3C.52
     *                    DELEXKP1,recip_PSTAR,RH,L_SHALLOW)
*/ --------------------------------------------------------------------
*D LAYCN3C.95
      REAL RH(NP_FIELD,NLEV)     ! IN REL HUMIDITY
      LOGICAL L_SHALLOW(NP_FIELD)
*I LAYCN3C.143
*CALL CONVEC_ENS
C      REAL AMDET_FAC
C      PARAMETER (AMDET_FAC=3.00)
*/ --------------------------------------------------------------------
*D LAYCN3C.230
c      WRITE(6,*) 'L_SHALLOW ',L_SHALLOW(I)
      IF(.NOT.L_SHALLOW(I))THEN
C       WRITE(6,*) 'RH ',RH(I,K)
c       WRITE(6,*) 'AMDET_FAC',AMDET_FAC
       AMDETK(I) = (EKP14(I) + EKP34(I))*(1.0-RH(I,K)/100.0)*AMDET_FAC
      ELSE
        AMDETK(I) = (EKP14(I) + EKP34(I)) * (1.0-1.0/(AEKP34*FCONV))
      END IF
*/ --------------------------------------------------------------------
*D LAYCN3C.212,214
C         Replace original formulation with a variable version
C         that uses a scalar variable AENT_VAR [0-1]
C         AENT_VAR=0, recovers the original scheme.
C         AENT_VAR=1, gives increased entrainment with altitude.
	  EKP14(I) =  PK(I) *
     *             (PK(I) - AKM12(K+1) - BKM12(K+1)*PSTAR(I)) *
     *              recip_PSTAR(I)*recip_PSTAR(I)

C          WRITE(6,*) 'RATIO:',EKP14(I)
C          WRITE(6,*) 'ORIG:',EKP14(I) *ENTCOEF * AEKP14
	  EKP14(I) =(AENT_VAR*recip_PSTAR(I))+
     *               ((1-2*AENT_VAR))*EKP14(I)
          EKP14(I) = EKP14(I) *ENTCOEF * AEKP14*FCONV
C          WRITE(6,*) 'NEW:',EKP14(I)
C
*D LAYCN3C.215,217
          EKP34(I) =  (AKM12(K+1)+BKM12(K+1)*PSTAR(I)) *
     *             (AKM12(K+1) + BKM12(K+1)*PSTAR(I) - PKP1(I)) *
     *              recip_PSTAR(I)*recip_PSTAR(I)
          EKP34(I) =(AENT_VAR*recip_PSTAR(I))+
     *	             ((1-2*AENT_VAR))*EKP34(I)
          EKP34(I) = EKP34(I) *ENTCOEF * AEKP34*FCONV
*/
*DECLARE CAPECNST
*D CAPECNST.2,6
*/
*DECLARE ENVIRO3A
*I ENVIRO3A.277
*CALL CONVEC_ENS
*/
*/
*DECLARE TERMCO1A
*D TERMCO1A.28
     *                    PSTAR,XSBMIN_AD)
*I TERMCO1A.94
      REAL XSBMIN_AD(NPNTS)  ! Threshold buoyancy for forced detrainment
                             ! Function of delta P
*I TERMCO1A.123
*CALL CONVEC_ENS
*D TERMCO1A.164
       THVEKP1 = (THEKP1(I)*(1.+C_VIRTUAL*QEKP1(I)) + XSBMIN_AD(I))
*/
*DECLARE PARCEL3C
*I PARCEL3C.560
        DO I=1,NDET
          XSBMIN_C(I)= XSBMIN_AD(INDEX1(I))
        ENDDO
*D PARCEL3C.576
     *                 PK_C,PKP1_C,EXK_C,EXKP1_C,
     *                 XSBMIN_C)
*D PARCEL3C.630
     *               QPI,QSEKP1,DELTAK,EXKP1,EKP14,EKP34,PSTAR,
     *               XSBMIN_AD)
*/
*DECLARE DETRAI1A
*D DETRAI1A.41
     *                     EXK,EXKP1,XSBMIN_AD)
*I DETRAI1A.121
      REAL XSBMIN_AD(NPNTS)  ! Threshold buoyancy for forced detrainment
                             ! Function of delta P
*D DETRAI1A.278
     *              BGMKP1,BDETK,XSBMIN_AD)
*D DETRAI1A.333
     *             BGMKP1,BRECAL,XSBMIN_AD)
*D DETRAI1A.422
     *             BGMKP1,BRECAL,XSBMIN_AD)
*/
*DECLARE THPDET1A
*D THPDET1A.29
     *                    DQSKP1,BGMKP1,BCALC,XSBMIN_AD)
*I THPDET1A.75
      REAL XSBMIN_AD(NPNTS)  ! Threshold buoyancy for forced detrainment
                             ! Function of delta P
*I THPDET1A.89
*CALL CONVEC_ENS
*D THPDET1A.97
     *                        (QEKP1(I)-QSEKP1(I)) + XSBMIN_AD(I))
*D THPDET1A.102
     *                                             + XSBMIN_AD(I))
*/
*DECLARE C_ROUGH
*D C_ROUGH.11
      REAL Z0HSEA,Z0MIZ,Z0SICE
*D C_ROUGH.13,14
*CALL CONVEC_ENS
      PARAMETER(Z0HSEA = 1.0E-4,
*/
*DECLARE C_LSPFRM
*D AYY2F400.28,37
*COMDECK CONVEC_ENS_2
C
       REAL CA,PCF,CFMIN,CT,VF1,VFPOWER
C
      COMMON /COMMON_CONVEC_ENS_2/ CA,PCF,CFMIN,CT,
     +VF1,VFPOWER
C
*/
*DECLARE LSPFOR2D
*I    LSPFOR2D.102
*CALL CONVEC_ENS_2
*/
*I    LSPFOR2D.259
C      WRITE(6,*) 'LSPFORM: CA ',CA
C      WRITE(6,*) 'LSPFORM: PCF ',PCF
C      WRITE(6,*) 'LSPFORM: CFMIN ',CFMIN
C      WRITE(6,*) 'LSPFORM: CT ',CT
C      WRITE(6,*) 'LSPFORM: VF1 ',VF1
C      WRITE(6,*) 'LSPFORM: VFPOWER  ',VFPOWER
C
*/
*DECLARE READLSA1
*I READLSA1.88
*CALL CONVEC_ENS

      NAMELIST /CONVEC_ENS_1/ QPIXS_DEEP,QPIXS_SHALLOW,
     +QPIXS_MID,THPIXS_DEEP,THPIXS_SHALLOW,THPIXS_MID,
     +XSBMIN,Z0FSEA,CAPE_TS,AENT_VAR,AMDET_FAC,R_DET,
     +FCONV

*CALL CONVEC_ENS_2

      NAMELIST /CONVEC_ENS_2/ CA,PCF,CFMIN,CT,
     +VF1,VFPOWER

*B READLSA1.132
      WRITE(6,*)' About to read CONVEC_ENS_1 namelist'
      REWIND 5
      READ(5,CONVEC_ENS_1)
      WRITE(6,CONVEC_ENS_1)
      WRITE(6,*)' About to read CONVEC_ENS_2 namelist'
      REWIND 5
      READ(5,CONVEC_ENS_2)
      WRITE(6,CONVEC_ENS_2)
      REWIND 5
