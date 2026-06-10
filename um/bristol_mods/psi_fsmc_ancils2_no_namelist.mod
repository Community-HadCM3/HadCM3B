*IDENT FSMC_PSI
*/
*/ CHANGE VEGETATION SOIL MOISTURE STRESS TO BE LINEAR IN SOIL
*/ MOISTURE POTENTIAL BASED ON RECENT OPTIONS ADDED TO JULES
*/
*/ P O HOPCROFT 5-2018
*/
*/ ====================================================================
*DECLARE BL_CTL1
*I BL_CTL1.204
     &  D1(JSAT_SOILW_SUCTION),D1(JCLAPP_HORN),
*/---------------------------------------------------------------------
*DECLARE BL_IC7A
*I BL_IC7A.118
     &  SAT_SOILW_SUCTION,CLAPP_HORN,
*I BL_IC7A.233
      REAL
     & SAT_SOILW_SUCTION(LAND_FIELD)
     & ,CLAPP_HORN(LAND_FIELD)
*I BL_IC7A.665
     &  SAT_SOILW_SUCTION,CLAPP_HORN,
*/---------------------------------------------------------------------
*DECLARE PHYSIO7A
*I PHYSIO7A.36
     &, SAT_SOILW_SUCTION,CLAPP_HORN
*I PHYSIO7A.95
      REAL
     & SAT_SOILW_SUCTION(LAND_FIELD)
     & ,CLAPP_HORN(LAND_FIELD)
*D PHYSIO7A.199
     &, WT_EXT,FSMC,N,SAT_SOILW_SUCTION,CLAPP_HORN)
*D PHYSIO7A.227
     &, WT_EXT,FSMC,N,SAT_SOILW_SUCTION,CLAPP_HORN)
*/---------------------------------------------------------------------

*DECLARE SMCEXT7A
*D SMCEXT7A.25
     &,WT_EXT,FSMC,IPFT,SAT_SOILW_SUC,CLAPP_HORN)
*I SMCEXT7A.101
!     New for alternative FSMC calculation
!
      REAL, PARAMETER :: RHO_WATER=1000.0 !  Density pure water (kg m-3)
      REAL, PARAMETER :: G=9.81           !  Mean accel due to gravity
                            !   at earths surface (m s-2)
      REAL PSI(NPNTS,NSHYD)
                ! (negative) soil water potential (in Pa) on layers
      REAL SAT_SOILW_SUC(NPNTS)
      REAL CLAPP_HORN(NPNTS)
      INTEGER FSMC_SHAPE      ! controls choice of FSMC calculation
                            ! 0 - linear in soil moisture content
                            !   (default in HadCM3 and JULES).
                            ! 1 - linear in soil moisture potential
      REAL BRACKET
    ! Intermediate step in calculation when l_vg_soil=True.
      REAL STHU_LOCAL
    ! Local value of sthu (after making sure it is not below sthu_min).
      REAL BEXP
    ! Exponent in soil hydraulic characteristics.
      REAL, PARAMETER :: STHU_MIN=0.01
    ! Minimum value of sthu for use in the calculation.
      REAL HH             ! Absolute soil water suction (m).
      REAL SATHH       ! If l_vg_soil=False, absolute value of the
                    !  soil matric suction at saturation (m).
    ! If l_vg_soil=True, sathh = 1 / alpha, where alpha (in m-1) is a
    ! parameter in the van Genuchten model.

      INTEGER, PARAMETER :: NTYPE=9
      INTEGER IPFT,PFT

*COMDECK SMCEXT_ENS
C
      REAL PSI_OPEN(NTYPE),PSI_CLOSE(NTYPE)
      COMMON /COMMON_SMCEXT_ENS/ PSI_OPEN,PSI_CLOSE
*/
*I SMCEXT7A.102
C
*CALL SMCEXT_ENS
      LOGICAL L_VG_SOIL
*/--------------------------------------------------------------------
*I SMCEXT7A.107
        DO N = 1,NSHYD
           PSI(I,N)=0.0
        END DO
*/--------------------------------------------------------------------
*I SMCEXT7A.109
      IF(IPFT.GT.5) THEN
       FSMC_SHAPE=0  !  For non-vegetated surface use original
      ELSE
       FSMC_SHAPE=1  !  For vegetated surfaces use new psi-based.
      ENDIF
      L_VG_SOIL=.FALSE.

      ! Values below are from JULES suite u-ax680 by Anna Harper:
 !     DO PFT=1,NPFTM1
 !      PSI_CLOSE(PFT)=-0.75E6
 !      PSI_OPEN(PFT)=-0.033E6
 !     ENDDO



!----------------------------------------------------------------------
!   Calculates the absolute soil water suction (in m) from the
!   volumetric soil water content as a fraction of saturation.
!----------------------------------------------------------------------


      DO N=1,NSHYD
       DO J=1,TILE_PTS
        I=TILE_INDEX(J)

	BEXP=CLAPP_HORN(I)
	if(BEXP.LT.0.5) BEXP=0.5
	IF(BEXP.GT.11.2) BEXP=11.2

	SATHH=SAT_SOILW_SUC(I)
	if(SATHH.LT.0.005) SATHH=0.005
	IF(SATHH.GT.0.05) SATHH=0.05

        IF (STHU(I,N) < STHU_MIN) THEN
           STHU_LOCAL = STHU_MIN
        ELSE
           STHU_LOCAL = STHU(I,N)
        END IF

	IF ( L_VG_SOIL ) THEN
          BRACKET = -1.0 + STHU_LOCAL ** ( -BEXP - 1.0 )
          HH = SATHH * BRACKET ** ( BEXP / ( BEXP + 1.0 ) )
        ELSE
          HH  =  SATHH / (STHU_LOCAL ** BEXP)
        END IF


        PSI(I,N) = - HH * RHO_WATER * G

        !WRITE(6,*) 'IPFT',IPFT
	!WRITE(6,*) 'BEXP',BEXP
	!WRITE(6,*) 'SATHH',SATHH
        !WRITE(6,*) 'HH', HH
	!WRITE(6,*) 'PSI(I,N)',PSI(I,N)
       ENDDO
      ENDDO
*/--------------------------------------------------------------------
*I SMCEXT7A.114
      IF ( FSMC_SHAPE == 0 ) THEN
*/--------------------------------------------------------------------
*I SMCEXT7A.127
      ELSE
      DO N=1,NSHYD
        DO J=1,TILE_PTS
          I=TILE_INDEX(J)

          FSMC_L(I,N)=(PSI(I,N)-PSI_CLOSE(IPFT))
     &           /(PSI_OPEN(IPFT)-PSI_CLOSE(IPFT))
          FSMC_L(I,N)=MAX(FSMC_L(I,N),0.0)
          FSMC_L(I,N)=MIN(FSMC_L(I,N),1.0)

          FSMC(I)=FSMC(I)+F_ROOT(N)*FSMC_L(I,N)

        ENDDO
       ENDDO

      ENDIF
*/--------------------------------------------------------------------
*DECLARE READLSA1
*I READLSA1.93
*CALL NSTYPES
*CALL SMCEXT_ENS

      NAMELIST /SMCEXT_ENS/ PSI_OPEN,PSI_CLOSE
*/
*B READLSA1.131
      WRITE(6,*) 'About to set psi open/close values'

      do j=1,5
         psi_close(j)=-1.7e6
         psi_open(j)=-0.2e6
      end do
      do j=6,9
         psi_close(j)=-1.33e6
         psi_open(j)=-0.6e6
      end do
