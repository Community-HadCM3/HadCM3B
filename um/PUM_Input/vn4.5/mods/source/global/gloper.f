*IDENT GL405F
*/
*/Purpose :
*/ Fortran Mods required with UM 4.5 for the Global Model
*/
*/History :
*/ 09/04/99 : Upgrade 4.4 gloper.f to 4.5. D Robinson.
*/ 28/04/99 : IO_BUFF mods removed. D Robinson.
*/ 28/04/99 : SM010798 replaced with API0F406. D Robinson.
*/ 19/05/99 : Add GDR1F406. D Robinson.
*/ 28/09/99 : Add GDR2F406. W Hardy
*/ 22/02/00 : Add FFSM_MOS to produce MOSOUT file. P Smith
*/
*/Contents :
*/ ARNRICMD   Change to the critical Richardson numbers.
*/ ARNLENMX   Increase asymptotic mixing length for momentum.
*/ SL260698   Remove check for shallow convection on CMT pressure
*/            gradient term.
*/ IC290598   Change timescale for destruction of CAPE.
*/ ADS1F406   New PSML calculation.
*/ VSB1F406   Various mods required for IAU runs.
*/ LONGOUTF   Control over diagnostic output.
*/ APICFL1    Keep within CFL limit for CMT.
*/ GDR0F406   Correction for G-M parallel running with 3DVAR.
*/ GPS0F406   Fix STASH accumulations/means with times list.
*/ GBC0F406   Fix TIMER so that CPU Times are correct with SHMEM_NAM
*/ ASM1F406   Correct overwriting of U if 4,218 selected but L_MURK false
*/ GSM2F406   Remove most of LSMASK=.TRUE. lines from TSTMSK
*/ API0F406   Mod to cloud scaling for CAPE closure.
*/ GDR1F406   Extra swapbounds for (12,202) - Omega on P levels.
*/ GDR2F406   Removes flush of unit 6.
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT ARNRICMD
*/
*/ -- These changes are from version 3.4 --
*/
*/   Change to the critical Richardson numbers for diagnosing the top
*/   of the boundary layer and whether it can deepen in a timestep.
*/
*/                                    R.N.B.Smith  09/01/95
*/
*/
*/ =====================================================================
*/  Mods to deck < KMKH3A > follow ....
*/
*DECLARE KMKH3A
*/
*B KMKH3A.16
CLL   3.5  09/01/95   Change to the critical Richardson numbers for
CLL                   diagnosing the top of the boundary layer and
CLL                   determining whether it can deepen in a timestep.
CLL
CLL                                    R.N.B. Smith
CLL
*D KMKH3A.448
          IF ( .NOT.TOPBL(I) .AND. (RI(I,K).GT.0.2 .OR. K.GT.MBL) ) THEN
*D KMKH3A.556
            IF ( RIT .LE. 0.0 ) THEN
*/
*/       - End of mod
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT ARNLENMX
*/
*/ -- These changes are from version 3.4 --
*/
*/   Increase the asymptotic mixing length for momentum.
*/
*/                                    R.N.B.Smith  25/07/95
*/
*/
*/ =====================================================================
*/  Mods to deck < EXCOEF3A > follow ....
*/
*DECLARE EXCOEF3A
*/
*B EXCOEF3A.17
CLL   4.1  25/07/95   Increase the asymptotic mixing length for
CLL                   momentum (lambdam).   R.N.B.Smith
CLL
*D EXCOEF3A.174
*D EXCOEF3A.177,EXCOEF3A.178
        LAMBDAM = MAX ( LAMBDA_MIN , 0.30*ZH(I) )
        LAMBDAH = MAX ( LAMBDA_MIN , 0.15*ZH(I) )
*/
*/    .... end of mods to deck EXCOEF3A
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT SL260698
*/
*/  Remove check for shallow convection on CMT pressure
*/  gradient term.  Term is applied to all convective
*/  types
*/
*DECLARE LIFPAR3A
*D LIFPAR3A.236
*D LIFPAR3A.239
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT IC290598
*/
*/ Change timescale for destruction of CAPE when there's CAPE
*/ closure in the convection scheme.
*/ Reduce from 2 hr (default) to 1 hr.
*/                                    I Culverwell (29/05/98)
*/
*DECLARE CAPECNST
*D CAPECNST.6
      PARAMETER ( CAPE_TS = 3600.0 )
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID ADS1F406
*/////////////////////PMSL1A//////////////////////////////////
*DECLARE PMSL1A
*I GSS5F402.14
CLL  Purpose: New calculation of pmsl for orography above
CLL     a set critical height. Pressure is calculated
CLL     from the geostrophic wind, by iteratively solving
CLL     a Poisson equation (Pielke & Cram 1987 Weather
CLL     and Forcasting pp229-236).
CLL     This is done using a  SSOR method similar to that found
CLL     in Numerical Recipes p857 and includes
CLL     Chebyshev accleration (p859 19.5.30).
CLL
CLL     Critical height=500, No. of iterations=20,
CLL     Jacobi radius estimate as COS(PI/N) (p858 19.5.24)
CLL     Typical Number of points in NS-EW in relaxation area (N)=18
CLL
CLL  4.6    13/01/99 David Cameron and Deborah Salmond
CLL
*/ *D PMSL1A.25,GSS5F402.16
*D GSM1F405.558,560
     *(P_MSL,PL,PSTAR,P_EXNER_HALF,THETA,Q,PHI_STAR
     * ,ROW_LENGTH,P_ROWS
     * ,POINTS,P_LEVELS,Q_LEVELS,L,AKH,BKH
     * ,EW_SPACE,NS_SPACE,COS_P_LATITUDE
     * ,START,END
     * ,ICODE,CMESSAGE )
*I PMSL1A.27

*D GSS5F402.18
     * ROW_LENGTH  !IN
     *,P_ROWS      !IN
     *,POINTS    !IN Number of points per level
*I GSS5F402.20
     *, ICODE    !OUT    RETURN CODE   :  IRET=0   NORMAL EXIT
*I PMSL1A.47
     *,EW_SPACE  !IN    LONGITUDE GRID SPACING
     *,NS_SPACE  !IN    LATITUDE GRID SPACING
     *,COS_P_LATITUDE(POINTS) !IN Cosine of latitudes on pressure grid

      CHARACTER*80 CMESSAGE

      LOGICAL L_PMSL_NEW
      PARAMETER (L_PMSL_NEW=.TRUE.)

*D PMSL1A.60
      REAL TS(POINTS)    ! Surface Temperature
*I PMSL1A.61
*IF DEF,MPP
*CALL PARVARS
      INTEGER ROW_LENGTH_GLOBAL
      INTEGER P_ROWS_GLOBAL
      INTEGER POINTS_GLOBAL
*ENDIF
*D GSS5F402.38,GSS5F402.39
      TS(I)=THETA(I,L)*P_EXNER_FULL*TEMP(I)
      TS(I)=TS(I)*(1.0+C_VIRTUAL*Q(I,1))
      TEMP(I)=(TS(I)+LAPSE*ONE_OVER_G*PHI_STAR(I))/TS(I)
*I GSS5F402.54
*IF DEF,MPP

*IF -DEF,T3E
        ICODE=1
        CMESSAGE='PMSL: MPP version for T3E only using SHMEM'
*ENDIF
      ROW_LENGTH_GLOBAL=GLSIZE(1)
      P_ROWS_GLOBAL=GLSIZE(2)
      POINTS_GLOBAL=ROW_LENGTH_GLOBAL*P_ROWS_GLOBAL

*ENDIF

      IF (L_PMSL_NEW) THEN
      CALL       NPMSL(P_MSL,PSTAR
     *,                PHI_STAR,THETA,TS
     *,                COS_P_LATITUDE,EW_SPACE,NS_SPACE
     *,                ROW_LENGTH,P_ROWS
     *,                POINTS,P_LEVELS
*IF DEF,MPP
     *,                ROW_LENGTH_GLOBAL,P_ROWS_GLOBAL,POINTS_GLOBAL
*ENDIF
     *                                )
      ENDIF
*I PMSL1A.108
*IF -DEF,MPP

      SUBROUTINE NPMSL(P_MSL,PSTAR
     *,                PHI_STAR,THETA,TS
     *,                COS_P_LATITUDE,EW_SPACE_DEG,NS_SPACE_DEG
     *,                ROW_LENGTH,P_ROWS
     *,                POINTS,P_LEVELS
     *                                )
*ELSE
      SUBROUTINE NPMSL(P_MSL_LOCAL,PSTAR_LOCAL
     *,                PHI_STAR_LOCAL,THETA_LOCAL,TS_LOCAL
     *,                COS_P_LATITUDE_LOCAL,EW_SPACE_DEG,NS_SPACE_DEG
     *,                ROW_LENGTH_LOCAL,P_ROWS_LOCAL
     *,                POINTS_LOCAL,P_LEVELS
     *,                ROW_LENGTH,P_ROWS,POINTS)

      IMPLICIT NONE
C
C DEFINE GLOBAL VARIABLES
C
      INTEGER
     * ROW_LENGTH_LOCAL !IN NUMBER OF POINTS PER ROW
     *,P_ROWS_LOCAL     !IN NUMBER OF ROWS
     *,POINTS_LOCAL     !IN NUMBER OF POINTS PER LEVEL

      REAL
     * P_MSL_LOCAL(POINTS_LOCAL)  !IN/OUT MEAN SEA LEVEL PRESSURE
     *,PSTAR_LOCAL(POINTS_LOCAL)  !IN SURFACE PRESSURE
     *,PHI_STAR_LOCAL(POINTS_LOCAL) !IN SURFACE GEOPOTENTIAL
     *,THETA_LOCAL(POINTS_LOCAL)
                        !IN POTENTIAL TEMPERATURE ON MODEL LEVELS
     *,TS_LOCAL(POINTS_LOCAL)      !IN SURFACE TEMPERATURE
     *,COS_P_LATITUDE_LOCAL(POINTS_LOCAL)
                       !IN COSINE OF LATITUDES ON PRESSURE GRID
     *,EXNERT_LOCAL(POINTS_LOCAL) ! NEW EXNER PRESSURE
C
C DEFINE PE0'S VARIABLES
C
*ENDIF
      INTEGER
     * ROW_LENGTH   !IN NUMBER OF POINTS PER ROW
     *,P_ROWS       !IN NUMBER OF ROWS
     *,POINTS       !IN NUMBER OF POINTS PER LEVEL
     *,P_LEVELS   !IN NUMBER OF MODEL LEVELS

      REAL
     * P_MSL(POINTS)  !IN/OUT MEAN SEA LEVEL PRESSURE
     *,PSTAR(POINTS)  !IN SURFACE PRESSURE
     *,PHI_STAR(POINTS) !IN SURFACE GEOPOTENTIAL
     *,THETA(POINTS)   !IN POTENTIAL TEMPERATURE ON MODEL LEVELS
     *,TS(POINTS)      !IN SURFACE TEMPERATURE
     *,COS_P_LATITUDE(POINTS) !IN COSINE OF LATITUDES ON PRESSURE G
     *,EW_SPACE_DEG   !IN EAST-WEST GRIDSPACE IN DEGREES
     *,NS_SPACE_DEG   !IN NORTH-SOUTH GRIDSPACE IN DEGREES

C
C DEFINE LOCAL VARIABLES
C
      REAL
     * EXNERS(POINTS)
                  ! EXNER PRESSURE CALCULATED FROM SURFACE PRESSURE
     *,EXNERM(POINTS)   ! EXNER PRESSURE CALCUALTED FROM MSLP
     *,EXNERT(POINTS,2) ! NEW EXNER PRESSURE
     *,AVEXNER(POINTS)  ! EXNER PRESSURE REQUIRED IN OVERRELAXTION EQN
     *,OROG(POINTS)     ! LAND SURFACE OROGRAPHY
     *,TEMPS            ! TEMPERATURE AT MEAN SEA LEVEL
     *,THETAS(POINTS)   ! POTENTIAL TEMPERATURE AT MEAN SEA LEVEL
     *,FUG(POINTS)      ! CORIOLIS PARAMETER TIMES GEOSTROPHIC U WIND
     *,FVG(POINTS)      ! CORIOLIS PARAMETER TIMES GEOSTROPHIC V WIND
     *,F(POINTS)        ! FORCING FUNCTION RHS OF EQN()
     *,SPHLO1(POINTS)   ! LONGITUNDINAL SPHERICAL TERM
     *,SPHLO2(POINTS)   ! LONGITUNDINAL SPHERICAL TERM SQUARED
     *,SPHLA1   ! LATITUNDINAL SPHERICAL TERM
     *,SPHLA2   ! LATITUNDINAL SPHERICAL TERM SQUARED
     *,CHGT     ! OROGRAPHIC HEIGHT ABOVE WHICH RELAXATION OCCURS
     *,NITER            ! NUMBER OF ITERATIONS
     *,ORR              ! OVER RELAXATION FACTOR
     *,OORR             ! OVER RELAXATION FACTOR AT PREVIOUS ITERATION
     *,RHO              ! SPHERICAL RADIUS OF CONVERGENCE
     *,N                ! TYPICAL NUMBER OF POINTS ABOVE CHGT
     *,EW_SPACE         ! EAST-WEST GRIDSPACE IN RADIANS
     *,NS_SPACE         ! NORTH-SOUTH GRIDSPACE IN RADIANS

      REAL
     * TRIGS(ROW_LENGTH)   ! HOLDS TRIGONOMETRIC FUNCTIONS NEEDED BY
     *                !    FOURIER, FFT99 AND FFT991

      INTEGER
     *        IFAX(10) !OUT HOLDS FACTORS OF ROW_LENGTH
     *,       FILTER_WAVE_NUMBER(P_ROWS)
     &     ! LAST WAVE NUMBER ON EACH ROW WHICH IS NOT FILTERED
     *, NORTHERN_FILTERED_ROW !IN LAST ROW, MOVING EQUATORWARDS,
     *                          ! IN NORTHERN HEMISPHERE
     *                          ! ON WHICH FILTERING IS PERFORMED.
     *, SOUTHERN_FILTERED_ROW !IN LAST ROW, MOVING EQUATORWARDS,
     *, FILTER_SPACE


C
C WORKSPACE USAGE
C
      REAL AA(POINTS),BB(POINTS),PRE(POINTS),FAC
      INTEGER INDEX1,INDEX2
C
*IF DEF,MPP
*CALL PARVARS
*ENDIF
C VARIABLES REQUIRED FOR LOOPS
C
      INTEGER I,JJ,II,KK,START,END,MM
C
C PARAMETERS AND CONSTANTS
C
      REAL
     * ONE_OVER_G !
*CALL C_G
*CALL C_A
*CALL C_R_CP
*CALL C_LAPSE
*CALL C_PI
      PARAMETER(ONE_OVER_G=1./G,N=15.)

      REAL FILTER_LAT_LIMIT
      REAL COS_FILTER_LAT_LIMIT
      REAL MIN_RETAINED_WAVE

*IF DEF,MPP,AND,DEF,T3E
      INTEGER PE_DATASTART,J
      INTEGER START_LOCAL,END_LOCAL

      INTEGER ADD,REM_ADD
      COMMON/ADDRESSES/ ADD,REM_ADD

      REAL POWER,P_MSL_AVERAGE
      REAL PE0_ARRAY(POINTS)
      POINTER(PTR,PE0_ARRAY)
*ENDIF
C
C   CONSTANTS
C
      START=1
      END=POINTS
      RHO=COS(PI/N)
      CHGT=500.
      NITER=20
*IF DEF,GLOBAL
      FILTER_LAT_LIMIT=60
      MIN_RETAINED_WAVE=250000
*ENDIF

*IF DEF,MPP,AND,DEF,T3E
C
C  SET UP GLOBAL DIMENSIONS
C
      PE_DATASTART=(DATASTART(2)-1)*ROW_LENGTH+
     1               DATASTART(1)-1
C

C
C  COLLECT FROM PSTAR_LOCAL TO PSTAR
C
      ADD=LOC(PSTAR)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()


      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_PUT(
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  PSTAR_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),ROW_LENGTH_LOCAL-2,0)
      ENDDO

      CALL BARRIER()

      ADD=LOC(P_MSL)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()

      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_PUT(
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  P_MSL_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),ROW_LENGTH_LOCAL-2,0)
      ENDDO

      CALL BARRIER()

      ADD=LOC(THETA)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()

      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_PUT(
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  THETA_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),ROW_LENGTH_LOCAL-2,0)
      ENDDO

      CALL BARRIER()

      ADD=LOC(TS)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()

      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_PUT(
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  TS_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),ROW_LENGTH_LOCAL-2,0)
      ENDDO

      CALL BARRIER()

      ADD=LOC(PHI_STAR)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()

      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_PUT(
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  PHI_STAR_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),
     1                             ROW_LENGTH_LOCAL-2,0)
      ENDDO

      CALL BARRIER()

      ADD=LOC(COS_P_LATITUDE)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()

      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_PUT(
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  COS_P_LATITUDE_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),
     1                             ROW_LENGTH_LOCAL-2,0)
      ENDDO
      CALL BARRIER()
      START_LOCAL=1
      END_LOCAL=POINTS_LOCAL
      IF(MYPE.EQ.0)THEN

*ENDIF

      EW_SPACE=PI_OVER_180*EW_SPACE_DEG
      NS_SPACE=PI_OVER_180*NS_SPACE_DEG
C
C SET UP SOME LOCAL ARRAYS
C
        SPHLA1=1./(NS_SPACE*A)
        SPHLA2=(NS_SPACE*A)**2

*IF DEF,GLOBAL

C
C  NORTH POLE SET P_MSL AT ROWS 1 AND 2  TO AVERAGE OF ROW 2
C
      P_MSL_AVERAGE=0.
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH
      P_MSL_AVERAGE=P_MSL_AVERAGE+P_MSL(I)
      ENDDO
      P_MSL_AVERAGE=P_MSL_AVERAGE/ROW_LENGTH

      DO JJ=1,2
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH*(JJ-1)
      P_MSL(I)= P_MSL_AVERAGE
      ENDDO
      ENDDO
C
C  SOUTH POLE SET P_MSL AT ROWS P_ROWS & P_ROWS-1
C                                     TO AVERAGE OF ROW P_ROWS-1
C
      P_MSL_AVERAGE=0.
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH*(P_ROWS-2)
      P_MSL_AVERAGE=P_MSL_AVERAGE+P_MSL(I)
      ENDDO
      P_MSL_AVERAGE=P_MSL_AVERAGE/ROW_LENGTH

      DO JJ=P_ROWS-1,P_ROWS
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH*(JJ-1)
      P_MSL(I)= P_MSL_AVERAGE
      ENDDO
      ENDDO

*ENDIF

*IF DEF,T3E
      DO I=START,END
        EXNERS(I)=(PSTAR(I)/100000.)
        EXNERM(I)=(P_MSL(I)/100000.)
      ENDDO
      CALL POWR_V(END-START+1,EXNERS(START),KAPPA,EXNERS(START))
      CALL POWR_V(END-START+1,EXNERM(START),KAPPA,EXNERM(START))
*ELSE
      DO I=START,END
        EXNERS(I)=(PSTAR(I)/100000.)**KAPPA
        EXNERM(I)=(P_MSL(I)/100000.)**KAPPA
      ENDDO
*ENDIF
      DO I=START,END
        OROG(I)=ONE_OVER_G*PHI_STAR(I)
        TEMPS   =TS(I)+LAPSE*OROG(I)
        THETAS(I)=TEMPS   /EXNERM(I)
        SPHLO1(I)=1./(EW_SPACE*A*COS_P_LATITUDE(I))
        SPHLO2(I)=(EW_SPACE*A*COS_P_LATITUDE(I))**2.
        PRE(I)=(SPHLO2(I)*SPHLA2)/((2*SPHLO2(I))+(2*SPHLA2))
        EXNERT(I,1)=EXNERM(I)
        EXNERT(I,2)=EXNERM(I)
        AVEXNER(I)=EXNERM(I)
      ENDDO
C
C CALCULATE GEOSTROPHIC WIND
C
      DO JJ=1,P_ROWS
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH*(JJ-1)
        IF (II.EQ.1) THEN
          INDEX1=I+1
          INDEX2=JJ*ROW_LENGTH
        ELSEIF(II.EQ.ROW_LENGTH) THEN
          INDEX1=1+((JJ-1)*ROW_LENGTH)
          INDEX2=I-1
        ELSE
          INDEX1=(I+1)
          INDEX2=(I-1)
        ENDIF
        FVG(I)=0.5*SPHLO1(I)*((PHI_STAR(INDEX1)-PHI_STAR(INDEX2))
     +          +CP*THETA(I)*(EXNERS(INDEX1)-EXNERS(INDEX2)))
        IF (JJ.EQ.1)THEN
          INDEX1=I+ROW_LENGTH
          INDEX2=I
          FAC=1.0
        ELSEIF (JJ.EQ.P_ROWS)THEN
          INDEX1=I
          INDEX2=I-ROW_LENGTH
          FAC=1.0
        ELSE
          INDEX1=I+ROW_LENGTH
          INDEX2=I-ROW_LENGTH
          FAC=0.5
        ENDIF
        FUG(I)=-FAC*SPHLA1*((PHI_STAR(INDEX1)-PHI_STAR(INDEX2))
     +          +CP*THETA(I)*(EXNERS(INDEX1)-EXNERS(INDEX2)))
      ENDDO
      ENDDO
C
C CALCULATE RHS OF EQUATION F
C
      DO I=START,END
        AA(I)=FVG(I)/THETAS(I)
        BB(I)=FUG(I)/THETAS(I)
      ENDDO
      DO JJ=2,P_ROWS-1
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH*(JJ-1)
        IF (II.EQ.1)THEN
          INDEX1=I+1
          INDEX2=JJ*ROW_LENGTH
        ELSEIF (II.EQ.ROW_LENGTH)THEN
          INDEX1=1+((JJ-1)*ROW_LENGTH)
          INDEX2=I-1
        ELSE
          INDEX1=I+1
          INDEX2=I-1
        ENDIF
        F(I)=(0.5/CP)*SPHLO1(I)*(AA(INDEX1)-AA(INDEX2))
     +        -(0.5/CP)*SPHLA1*(BB(I+ROW_LENGTH)-BB(I-ROW_LENGTH))
      ENDDO
      ENDDO

*IF DEF,GLOBAL
C
C  FILTER F
C
      CALL PMSL_SETFILT(TRIGS,IFAX,ROW_LENGTH,P_ROWS,
     &                   POINTS, COS_P_LATITUDE)


      COS_FILTER_LAT_LIMIT=COS(PI_OVER_180*FILTER_LAT_LIMIT)

      DO J=1,P_ROWS/2
      I=J*ROW_LENGTH
      IF(COS_P_LATITUDE(I).GT.COS_FILTER_LAT_LIMIT)THEN
      NORTHERN_FILTERED_ROW=J
      SOUTHERN_FILTERED_ROW=P_ROWS-J
      GOTO 9876
      ENDIF
      ENDDO

9876  CONTINUE

      DO J=1,P_ROWS
      I=J*ROW_LENGTH
      FILTER_WAVE_NUMBER(J) = ROW_LENGTH*A*EW_SPACE
     1                     *COS_P_LATITUDE(I)/MIN_RETAINED_WAVE
      ENDDO

      FILTER_SPACE = (ROW_LENGTH+2)*(NORTHERN_FILTERED_ROW-1+
     *                P_ROWS-SOUTHERN_FILTERED_ROW)

      CALL PMSL_FILTER (F,POINTS,FILTER_SPACE,
     2                  ROW_LENGTH,P_ROWS,
     3                  NORTHERN_FILTERED_ROW,
     4                  SOUTHERN_FILTERED_ROW,
     5                  FILTER_WAVE_NUMBER,
     &                  TRIGS,IFAX)
*ENDIF

C
C RELAXATION TO FIND EXNER TWIDEL
C
      DO KK=1,NITER
        IF(KK.EQ.1)THEN
          ORR=1.
        ELSEIF(KK.EQ.2)THEN
          ORR=1./(1.-((RHO**2.)/2.))
        ELSE
         ORR=1./(1.-((OORR*RHO**2.)/4.))
        ENDIF
      DO JJ=3,P_ROWS-2
      DO II=1,ROW_LENGTH
        I=II+ROW_LENGTH*(JJ-1)
        IF(OROG(I).GT.CHGT)THEN
        IF(II.EQ.1)THEN
          INDEX1=I+1
          INDEX2=JJ*ROW_LENGTH
          MM=1
        ELSEIF(II.EQ.ROW_LENGTH)THEN
          INDEX1=1+((JJ-1)*ROW_LENGTH)
          INDEX2=I-1
          MM=2
        ELSE
          INDEX1=I+1
          INDEX2=I-1
          MM=2
        ENDIF
        AVEXNER(I)=PRE(I)*((1./SPHLA2*(EXNERT(INDEX1,1)
     +            +EXNERT(INDEX2,MM)))
     +            +(1./SPHLO2(I)*(EXNERT(I+ROW_LENGTH,1)
     +            +EXNERT(I-ROW_LENGTH,2)))-F(I))
        EXNERT(I,2)=EXNERT(I,1)+ORR*(AVEXNER(I)-EXNERT(I,1))
        ENDIF
      ENDDO
      ENDDO
      DO I=START,END
        EXNERT(I,1)=EXNERT(I,2)
      ENDDO
        OORR=ORR
      ENDDO

*IF DEF,MPP,AND,DEF,T3E
      ENDIF
C
C  DISTRIBUTE FROM THETA_INC_GLOBAL TO THETA_INC
C
      CALL BARRIER()
      ADD=LOC(EXNERT)
      CALL BARRIER()
      CALL SHMEM_GET(REM_ADD,ADD,1,0)
      PTR=REM_ADD
      CALL BARRIER()

      DO J=2,P_ROWS_LOCAL-1
      CALL SHMEM_GET(
     1  EXNERT_LOCAL(2+(J-1)*ROW_LENGTH_LOCAL),
     1  PE0_ARRAY(1+PE_DATASTART+(J-2)*ROW_LENGTH),
     1  ROW_LENGTH_LOCAL-2,0)
      ENDDO
      CALL BARRIER()

      CALL SWAPBOUNDS
     1 (EXNERT_LOCAL,ROW_LENGTH_LOCAL,P_ROWS_LOCAL,1,1,1)


C
C CALCULATE NEW PMSL
C

!     DO I=START_LOCAL,END_LOCAL
!       P_MSL_LOCAL(I)=(EXNERT_LOCAL(I)**(1./KAPPA))
!     ENDDO

      POWER=1./KAPPA

      CALL POWR_V(END_LOCAL-START_LOCAL+1,
     &   EXNERT_LOCAL(START_LOCAL),POWER,EXNERT_LOCAL(START_LOCAL))

      DO I=START_LOCAL,END_LOCAL
        P_MSL_LOCAL(I)=100000.*EXNERT_LOCAL(I)
      ENDDO

*ELSE
      DO I=START,END
        P_MSL(I)=100000.*(EXNERT(I)**(1./KAPPA))
      ENDDO
*ENDIF
      RETURN
      END


*IF DEF,GLOBAL
CLL  SUBROUTINE PMSL_FILTER     ---------------------------------------
CLL
CLL  PURPOSE: FOURIER TRUNCATES ALL WAVES AFTER THE WAVE-NUMBER HELD
CLL           IN FILTER_WAVE_NUMBER FOR ALL ROWS WHERE FILTERING IS
CLL           NECESSARY. CALCULATED ON ONE PROCESSOR FOR PMSL
CLL           CALCULATION.
CLL
CLL  MODEL            MODIFICATION HISTORY FROM MODEL VERSION 4.5
CLL VERSION  DATE

      SUBROUTINE PMSL_FILTER
     1                 (FIELD,FIELD_LENGTH,FILTER_SPACE,
     2                  ROW_LENGTH,ROWS,
     3                  NORTHERN_FILTERED_ROW,
     4                  SOUTHERN_FILTERED_ROW,
     5                  FILTER_WAVE_NUMBER,
     &                  TRIGS,IFAX)


      INTEGER
     *  FIELD_LENGTH       !IN HORIZONTAL DIMENSION OF FIELD TO BE
     *                     !   FILTERED.
     *, ROW_LENGTH         !IN NUMBER OF POINTS ON A ROW.
     *, ROWS
     *, NORTHERN_FILTERED_ROW !IN LAST ROW, MOVING EQUATORWARDS,
     *                          ! IN NORTHERN HEMISPHERE
     *                          ! ON WHICH FILTERING IS PERFORMED.
     *, SOUTHERN_FILTERED_ROW !IN LAST ROW, MOVING EQUATORWARDS,
     *                          ! IN SOUTHERN HEMISPHERE
     *                          ! ON WHICH FILTERING IS PERFORMED.
     *, FILTER_SPACE       !IN HORIZONTAL DIMENSION OF ARRAY NEEDED TO
     *                     ! HOLD DATA TO BE FILTERED TO PASS TO FFT'S.
     *, IFAX(10)           !IN HOLDS FACTORS OF ROW_LENGTH USED IN FFT'S
     *, FILTER_WAVE_NUMBER(ROWS)
     &     ! LAST WAVE NUMBER ON EACH ROW WHICH IS NOT FILTERED
      REAL
     * FIELD(FIELD_LENGTH) !INOUT HOLDS FIELD TO BE FILTERED.

      REAL
     * TRIGS(ROW_LENGTH)    !IN HOLDS TRIGONOMETRIC TERMS USED IN FFT'S

C   DEFINE LOCAL VARIABLES

      INTEGER
     &  I,J ,IJ
     &, LOT                 ! NUMBER OF DATA VECTORS PASSED TO FFT'S.
     &, JUMP                ! NUMBER OF STORAGE LOCATIONS BETWEEN THE
     &                      ! START OF CONSECUTIVE DATA VECTOR.
     &, INCREMENT           ! NUMBER OF STORAGE LOCATIONS BETWEEN EACH
     &                      ! ELEMENT OF THE SAME DATA VECTOR, 1, IF
     &                      ! CONSECUTIVE.
     &, FFTSIGN             ! PARAMETER DETERMINING WHETHER SPECTRAL
     &                      ! TO GRID-POINT (FFTSIGN = 1) OR GRID-POINT
     &                      ! TO SPECTRAL (FFTSIGN = -1) FFT'S ARE
     &                      ! REQUIRED.
      REAL
     *  FILTER_DATA(FILTER_SPACE)  ! HOLDS DATA PASSED TO FFT'S

C*L  EXTERNAL SUBROUTINE CALLS:------------------------------------
      EXTERNAL FOURIER
C*---------------------------------------------------------------------

      DO I=2,NORTHERN_FILTERED_ROW
        IJ = (I-2)*(ROW_LENGTH+2)
        IK = (I-1)*ROW_LENGTH
          DO J=1,ROW_LENGTH
            FILTER_DATA(IJ+J)=FIELD(IK+J)
          ENDDO
      ENDDO

CL COLLECT DATA FROM SOUTHERN HEMISPHERE.

      IL = (NORTHERN_FILTERED_ROW-1)*(ROW_LENGTH+2)
      DO I=SOUTHERN_FILTERED_ROW,ROWS-1
        IJ = IL+(I-SOUTHERN_FILTERED_ROW)*(ROW_LENGTH+2)
        IK = (I-1)*ROW_LENGTH
          DO J=1,ROW_LENGTH
            FILTER_DATA(IJ+J)=FIELD(IK+J)
          ENDDO
      ENDDO

      INCREMENT = 1
      JUMP = ROW_LENGTH+2
      FFTSIGN=-1
      LOT = ((NORTHERN_FILTERED_ROW-1)+(ROWS-SOUTHERN_FILTERED_ROW))

      CALL FOURIER(FILTER_DATA,TRIGS,IFAX,INCREMENT,JUMP,ROW_LENGTH,
     *            LOT,FFTSIGN)

        DO I=2,NORTHERN_FILTERED_ROW
          IJ = (I-2)*(ROW_LENGTH+2)
C 3 IS USED IN LOOP 320 COUNTER AS WAVE-NUMBER 0 HAS TO BE RETAINED.
          DO  J=3+2*FILTER_WAVE_NUMBER(I),ROW_LENGTH+2
            FILTER_DATA(IJ+J)=0.0
          ENDDO
        ENDDO

CL SOUTHERN HEMISPHERE DATA

      IL = (NORTHERN_FILTERED_ROW-1)*(ROW_LENGTH+2)
        DO I=SOUTHERN_FILTERED_ROW,ROWS-1
          IJ = IL+(I-SOUTHERN_FILTERED_ROW)*(ROW_LENGTH+2)
C 3 IS USED IN LOOP 320 COUNTER AS WAVE-NUMBER 0 HAS TO BE RETAINED.
          DO J=3+2*FILTER_WAVE_NUMBER(I),ROW_LENGTH+2
            FILTER_DATA(IJ+J)=0.0
          ENDDO
        ENDDO

      INCREMENT = 1
      JUMP = ROW_LENGTH+2
      FFTSIGN=1
      LOT = ((NORTHERN_FILTERED_ROW-1)+(ROWS-SOUTHERN_FILTERED_ROW))
      CALL FOURIER(FILTER_DATA,TRIGS,IFAX,INCREMENT,JUMP,ROW_LENGTH,
     *            LOT,FFTSIGN)

CL RESTORE DATA IN NORTHERN HEMISPHERE.

      DO I=2,NORTHERN_FILTERED_ROW
        IJ = (I-2)*(ROW_LENGTH+2)
        IK = (I-1)*ROW_LENGTH
          DO J=1,ROW_LENGTH
            FIELD(IK+J) = FILTER_DATA(IJ+J)
          ENDDO
        ENDDO

CL RESTORE DATA IN SOUTHERN HEMISPHERE.

      IL = (NORTHERN_FILTERED_ROW-1)*(ROW_LENGTH+2)
      DO I=SOUTHERN_FILTERED_ROW,ROWS-1
        IJ = IL+(I-SOUTHERN_FILTERED_ROW)*(ROW_LENGTH+2)
        IK = (I-1)*ROW_LENGTH
          DO J=1,ROW_LENGTH
            FIELD(IK+J) = FILTER_DATA(IJ+J)
          ENDDO
        ENDDO
      RETURN
      END
C
CLL   SUBROUTINE PMSL_SETFILT -----------------------------------
CLL
CLL   PURPOSE:
CLL   SUBROUTINE 'PMSL_SETFILT' - COMPUTES FACTORS OF N & TRIGONOMETRIC
CLL   FUNCTIONS REQUIRED BY PMSL_FILTER
CLL
CLL
CLL  MODEL            MODIFICATION HISTORY FROM MODEL VERSION 4.5


      SUBROUTINE PMSL_SETFILT(TRIGS,IFAX,N,ROWS,
     &                   P_FIELD, COS_P_LATITUDE)


      IMPLICIT NONE

      INTEGER
     *        IFAX(10) !OUT HOLDS FACTORS OF N

      INTEGER
     *        N       !IN NUMBER OF POINTS OF DATA ON A SLICE
     *,       ROWS   !IN NUMBER OF ROWS IN P_FIELD
     *,       P_FIELD !IN HOLDS NUMBER OF POINTS IN THE FIELD.

      REAL
     *     COS_P_LATITUDE(P_FIELD) !IN COSINE OF LATITUDE AT P POINTS.

      REAL
     *     TRIGS(N)   !OUT HOLDS TRIGONOMETRIC FUNCTIONS NEEDED BY
     *                !    FOURIER, FFT99 AND FFT991
C*   --------------------------------------------------------------

C*L   WORKSPACE. 2 ARRAYS ARE REQUIRED ----------------------------
      INTEGER
     *        JFAX(10) ! HOLDS FACTORS OF N BEFORE THEY ARE ORDERED
     *                 ! AND STORED IN IFAX
     *        ,LFAX(8) ! HOLDS LIST OF VALID FACTORS. LAST VALUE IS
     *                 ! MINUS PENULTIMATE ONE. THIS IS USED TO
     *                 ! SEND CODE TO THE ERROR MESSAGE AS N CONTAINS
     *                 ! AN INVALID FACTOR.
C*   --------------------------------------------------------------

C*L   NO EXTERNAL ROUTINES  ---------------------------------------
C*  ---------------------------------------------------------------

C LOCAL VARIABLES
      REAL
     *  DEL    ! HOLDS ANGLE IN RADIANS BETWEEN POINTS ON LATITUDE
     *         ! CIRCLE
     * ,ANGLE  ! HOLDS ANGLE IN RADIANS AT A POINT ON THE LATITUDE
     *         ! CIRCLE

      INTEGER
     *  K      ! LOOP COUNTER
     * ,I      ! LOOP COUNTER
     * ,NU     ! HOLDS CURRENT FACTORISED VALUE OF N
     * ,IFAC   ! HOLDS CURRENT FACTOR BEING TESTED FOR
     * ,L      ! HOLDS CURRENT POSITION IN LFAX ARRAY
     * ,NFAX   ! HOLDS TOTAL NUMBER OF FACTORS OF N

CL
CL ----------------------------------------------------------------
CL    SECTION 1.  INITIALISATION.
CL ----------------------------------------------------------------

      LFAX(1)=6
      LFAX(2)=8
      LFAX(3)=5
      LFAX(4)=4
      LFAX(5)=3
      LFAX(6)=2
      LFAX(7)=1
      LFAX(8)=-1

CL
CL ----------------------------------------------------------------
CL    SECTION 2.  SET TRIGONOMETRIC FUNCTIONS
CL ----------------------------------------------------------------

      DEL=4.0*ASIN(1.0)/N
      DO 200 K=0,N/2-1
        ANGLE=K*DEL
        TRIGS(2*K+1)=COS(ANGLE)
        TRIGS(2*K+2)=SIN(ANGLE)
 200  CONTINUE

CL
CL ----------------------------------------------------------------
CL    SECTION 3. FIND FACTORS OF N (8,6,5,4,3,2; ONLY ONE 8 ALLOWED)
CL               STORE FACTORS IN DESCENDING ORDER.
CL ----------------------------------------------------------------

C LOOK FOR SIXES FIRST AND STORE FACTORS IN DESCENDING ORDER
      NU=N
      IFAC=6
C K HOLDS NUMBER OF FACTORS FOUND. L IS USED TO MOVE THROUGH LIST OF
C VALID FACTORS.
      K=0
      L=1
  300 CONTINUE
      IF (MOD(NU,IFAC).EQ.0) THEN
C IF IFAC IS A FACTOR OF N.
        K=K+1
        JFAX(K)=IFAC
        IF (IFAC.EQ.8.AND.K.NE.1) THEN
          JFAX(1)=8
          JFAX(K)=6
        ENDIF
        NU=NU/IFAC
C IF N FACTORISES COMPLETELY JUMP PAST ERROR MESSAGE
        IF(NU.EQ.1) GO TO 310
C IF FACTOR IS NOT AN 8 SEE IF IT APPEARS MORE THAN ONCE.
        IF(IFAC.NE.8) GO TO 300
      ENDIF
      L=L+1
      IFAC=LFAX(L)
C IF NOT COMPLETELY FACTORISED GO BACK TO TOP OF PROCEDURE
      IF(IFAC.GT.1) GO TO 300

C ILLEGAL FACTOR IN N. PRINT ERROR MESSAGE THEN JUMP TO END OF
C ROUTINE.

      WRITE(6,1300) N
 1300 FORMAT(' ERROR IN SETFILT. N = ',I4,' CONTAINS AN ILLEGAL FACTOR')
      GO TO 330

C NOW REVERSE ORDER OF FACTORS SO THAT THEY ARE IN ASCENDING ORDER

  310 CONTINUE
      NFAX=K
      IFAX(1)=NFAX
      DO 320 I=1,NFAX
        IFAX(NFAX+2-I)=JFAX(I)
 320  CONTINUE
      IFAX(10)=N
 330  CONTINUE

CL    END OF ROUTINE SETFILT
      RETURN
      END

*ENDIF
*/////////////////////PHYDIA1A//////////////////////////////////
*DECLARE PHYDIA1A
*I GDR2F404.24
CLL  4.6  13/1/99  New argument COS_P_LATITUDE
CLL                and ROW_LENGTH, P_ROWS, EW_SPACE, NS_SPACE,
CLL                COS_P_LATITUDE passed to PMSL  Deborah Salmond
*I PHYDIA1A.32
     &  COS_P_LATITUDE,
*I PHYDIA1A.160
     *,COS_P_LATITUDE(P_FIELD)     !IN    COS(LAT) AT P POINTS
*/ *D PHYDIA1A.281,PHYDIA1A.282
*D GSM1F405.760,762
        CALL PMSL(P_MSL,P(1,Z_REF),PSTAR,P_EXNER_HALF,THETA,Q,PHI_STAR
     &    ,ROW_LENGTH,P_ROWS
     &    ,P_FIELD,P_LEVELS,Q_LEVELS,Z_REF,AKH,BKH
     &    ,EW_SPACE,NS_SPACE,COS_P_LATITUDE
     &    ,FIRST_FLD_PT,LAST_P_FLD_PT
     &    ,ICODE,CMESSAGE)
*/////////////////////ST_DIA21//////////////////////////////////
*DECLARE ST_DIA21
*I GDR3F404.1
CLL   4.6  13/1/99   COS_P_LATITUDE passed to PHY_DIAG  Deborah Salmond
*D ST_DIA21.278
     &     SEC_U_LATITUDE,COS_P_LATITUDE,
*/////////////////////ST_MEAN1//////////////////////////////////
*DECLARE ST_MEAN1
*I GDR3F404.7
CLL   4.6   13/1/99   COS_P_LATITUDE passed to PHY_DIAG  Deborah Salmond
CLL
*D ST_MEAN1.424
     &     EW_SPACE,NS_SPACE,SEC_U_LATITUDE,COS_P_LATITUDE,


*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID VSB1F406
*////////////////////////////////////////////////////////////
*/
*/ built by frcc at 08:55:59 on 08 February 1999
*/
*////////////////////////////////////////////////////////////
*///////////// start of mod to AC1A /////////////////////////
*DECLARE AC1A
*/*I APC0F405.807
*B ADS1F403.5
!    4.6 3/12/98  Remove zero ob check and MODEL_STATUS ref.  Stuart Bel
*D AC1A.51
*D AC1A.118,AC1A.119
*D AC1A.280,GDS1F402.70
*///////////// end of mod to AC1A ///////////////////////////
*///////////// start of mod to AC_CTL1 /////////////////////////
*DECLARE AC_CTL1
*/*I GDR6F405.83
*B AC_CTL1.10
!    4.6 3/12/98  Remove MODEL_STATUS from AC arglist  Stuart Bell
*D SB230293.252
     &  COS_U_LATITUDE, COS_P_LATITUDE, SEC_U_LATITUDE,
*D ABM3F400.363
     &  COS_U_LATITUDE, COS_P_LATITUDE, SEC_U_LATITUDE,
*///////////// end of mod to AC_CTL1 ///////////////////////////
*///////////// start of mod to ATMSTEP1 /////////////////////////
*DECLARE ATMSTEP1
*I ARN1F404.65
!    4.5+    20/11/98   Don't call IAU_CTL if FASTRUN. Stuart Bell
*D VSB2F404.4
      IF (L_IAU. AND. RUN_ASSIM_MODE.NE."NoIAU     ") THEN
*///////////// end of mod to ATMSTEP1 ///////////////////////////
*///////////// start of mod to GET_NAM2 /////////////////////////
*DECLARE GET_NAM2
*/*I GDR2F405.159
*B TJ080294.479
!    4.6  3.12.98   Dumpname fixed when MODEL_STATUS=SCS  Stuart Bell
*D GET_NAM2.331
      IF (MODEL_STATUS.EQ.'Operational'.OR.MODEL_STATUS.EQ.'SCS') THEN
*///////////// end of mod to GET_NAM2 ///////////////////////////
*///////////// start of mod to INITTIM1 /////////////////////////
*DECLARE INITTIM1
*I VSB2F404.32
!  4.5+    20/11/98   No IAU file if FASTRUN. Stuart Bell
*I INITTIM1.70
     &,    MODEL_IAU_HRS        ! IAU time to check MODEL_ANALYSIS_HRS
*D VSB2F404.44
       IF (L_IAU .AND. RUN_ASSIM_MODE.NE."NoIAU     ") THEN
*D VSB2F404.75
        MODEL_IAU_HRS=IAU_TIME_DAYS*24 + IAU_TIME_SECS/3600
*D VSB2F404.77
        IF (MODEL_IAU_HRS.NE.MODEL_ANALYSIS_HRS) THEN
*I VSB2F404.79
          write(6,*)"INITTIME: IAU TIME=",MODEL_IAU_HRS,
     *          " expected time=",MODEL_ANALYSIS_HRS
*D VSB2F404.82,VSB2F404.83
*///////////// end of mod to INITTIM1 ///////////////////////////
*///////////// start of mod to OP_EMER1 /////////////////////////
*DECLARE OP_EMER1
*I OP_EMER1.34
!  4.5+    20/11/98   Setup FASTRUN to skip 3DVAR.  Stuart Bell
*D OP_EMER1.71
        if(L_IAU)then
         RUN_ASSIM_MODE='NoIAU     '
        else
         RUN_ASSIM_MODE='None      '
        endif
*///////////// end of mod to OP_EMER1 ///////////////////////////
*///////////// start of mod to PPHEAD1A /////////////////////////
*DECLARE PPHEAD1A
*I PPHEAD1A.151
! hack verification time if running for less than 1 hour
        IF(RUN_TARGET_END(1).EQ.0 .AND.
     &     RUN_TARGET_END(2).EQ.0 .AND.
     &     RUN_TARGET_END(3).EQ.0 .AND.
     &     RUN_TARGET_END(4).EQ.0 )
     &   PP_INT_HEAD(LBMIN)=0
*///////////// end of mod to PPHEAD1A ///////////////////////////
*///////////// start of mod to SETTSCT1 /////////////////////////
*DECLARE SETTSCT1
*I GMG1F404.305
!  4.5+    20/11/98  Revise reset of T+0 DT if IAU. Stuart Bell
*D VSB2F404.104
*D VSB2F404.105,VSB2F404.115
        IF (STEP.EQ.ASSIM_FIRSTSTEPim(a_im)+ASSIM_STEPSim(a_im)
     *        .AND.LASSIMILATION) THEN
         write(6,*)"SETTSCT: Reset DataTime=ValidityTime at T+0"
*///////////// end of mod to SETTSCT1 ///////////////////////////
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID LONGOUTF
*/ Provide work-around for reducing amount of output produced by UM.
*/
*/ This mod hijacks a related env. variable which is already generated
*/ by the UMUI: "LONGOUTPUT".
*/ This Fortran mod requires a companion C modset: longoutputc.
*/ If LONGOUTPUT=true is set in SCRIPT (via UMUI) all current standard
*/ output is produced; otherwise, many information and warning messages
*/ are suppressed.
*/ The mod is valid against vn4.4 or vn4.5.
*/ R Rawlins 2 March 1999
*/
*COMDECK CPRINTST
! Comdeck holding print status for standard output messages
      INTEGER
     & PrStatus_Min    ! Minimum output, only essential messages
     &,PrStatus_Normal ! Normal informative messages + warnings
     &,PrStatus_Oper   ! Operational status, all informative messages
     &,PrStatus_Diag   ! Extra diagnostic messages
      PARAMETER(
     & PrStatus_Min    =1
     &,PrStatus_Normal =2
     &,PrStatus_Oper   =3
     &,PrStatus_Diag   =4)

      INTEGER PrintStatus ! Control volume of standard output messages
      COMMON/PrintSt/PrintStatus
! End Comdeck
*/
*/ Set print status in quick and dirty fashion by hijacking env var
*/ 'LONGOUTPUT'.
*DC UMSHELL1
*B UMSHELL1.66
! Initialise print status for standard output
      CALL InitPrintStatus
*DECK INITPRS1
!+ Initialise print status for standard output
!
! Subroutine Interface:
      Subroutine InitPrintStatus

      IMPLICIT NONE

!
! Description:
!   Initialises value of PrintStatus variable to control subsequent
!   printing of standard output to unit 6.
! Method:
! Use environment variable available from UMUI as switch as a stop-gap.
! Ultimately this should be provided through a UMUI panel.
! Current Code Owner: R Rawlins
!
! History:
! Version   Date     Comment
! -------   ----     -------
! 4.6      01/03/99  Supply as modset.
!
! Declarations:
!   These are of the form:-
!     INTEGER      ExampleVariable      !Description of variable
!
! Global variables (*CALLed COMDECKs etc...):
! Print status information in CPRINTST:
*CALL CPRINTST
! Subroutine arguments
! Local parameters:
      CHARACTER*(*) RoutineName
      PARAMETER (   RoutineName='InitPrintStatus')
! Local scalars:
      INTEGER ErrorStatus       ! Error return code
      CHARACTER*80 LongOutput   ! Text content of env variable
! Local dynamic arrays:
! Function & Subroutine calls:
      External Fort_Get_Env
     &        ,Set_Printstatus
!- End of header

      CALL Fort_Get_Env('LONGOUTPUT',10,LongOutput,80,ErrorStatus)

      IF(ErrorStatus.NE.0) THEN
        WRITE(6,*) RoutineName,': Warning: problem in reading ',
     &  'environment variable LONGOUTPUT, ErrorStatus=',ErrorStatus
      ENDIF

      IF(LongOutput(1:4).EQ.'true') THEN
        PrintStatus = PrStatus_Diag
      ELSE
        PrintStatus = PrStatus_Min
      ENDIF

! Set PrintStatus in C code for control of I/O messages
      CALL Set_Printstatus(PrintStatus)

      IF(PrintStatus.GE.PrStatus_Oper) THEN
        write(6,*) RoutineName,': PrintStatus initialised=',PrintStatus
      ENDIF

      RETURN
      END
*/
*DC ADDRES1
*I ADDRES1.40
! Print status information in CPRINTST:
*CALL CPRINTST
*B ADDRES1.192

      IF(PrintStatus.GE.PrStatus_Oper) THEN
*B ADDRES1.196
      ENDIF  ! PrintStatus test

*DC WSTLST1
*I GSS3F401.2008
! Print status information in CPRINTST:
*CALL CPRINTST
*I GSS3F401.2017
      IF(PrintStatus.GE.PrStatus_Oper) THEN
*I GSS1F400.1055
      ENDIF  ! PrintStatus test
*I WSTLST1.123

          IF(PrintStatus.GE.PrStatus_Oper) THEN
*I WSTLST1.134
          ENDIF  ! PrintStatus test

*I WSTLST1.139
      IF(PrintStatus.GE.PrStatus_Oper) THEN
*I WSTLST1.141
      ENDIF  ! PrintStatus test
*B WSTLST1.193
      IF(PrintStatus.GE.PrStatus_Normal) THEN
*I WSTLST1.193
      ENDIF  ! PrintStatus test
*/
*DC INITCTL1
*B INITCTL1.40
! Print status information in CPRINTST:
*CALL CPRINTST
*I GSM2F403.316
      IF(PrintStatus.GE.PrStatus_Oper) THEN
*I GSM2F403.324
      ENDIF  ! PrintStatus test
*I GSS1F305.417
          IF(PrintStatus.GE.PrStatus_Oper) THEN
*I GSS1F305.424
          ENDIF  ! PrintStatus test

*I GSM2F403.284
! Print status information in CPRINTST:
*CALL CPRINTST
*I GSM2F403.475
          IF(PrintStatus.GE.PrStatus_Normal) THEN
*I GSM2F403.486
          ENDIF  ! PrintStatus test
*/
*DC UMINDEX1
*I UMINDEX1.74
! Print status information in CPRINTST:
*CALL CPRINTST
*I UMINDEX1.161
      IF(PrintStatus.GE.PrStatus_Oper) THEN
*I WRB1F401.925
      ENDIF  ! PrintStatus test
*/
*DC F_TYPE1
*I GSS1F305.177
! Print status information in CPRINTST:
*CALL CPRINTST
*I F_TYPE1.102
      IF(PrintStatus.GE.PrStatus_Normal) THEN
*I F_TYPE1.118
      ENDIF  ! PrintStatus test
*/
*DC STATMPT1
*D STATMPT1.176,188
*/
*DC READLSA1
*B READLSA1.34
! Print status information in CPRINTST:
*CALL CPRINTST
*B ADR1F305.203
      IF(PrintStatus.GE.PrStatus_Oper) THEN
*I ADR1F305.203
      ENDIF  ! PrintStatus test
*I READLSA1.135
! Override diagnostic min/max; point-print, timestep-increments
!  if min. output requested.
      IF(PrintStatus.LE.PrStatus_Min) THEN
        LPRVXN=.FALSE.
        LPRVXNP=.FALSE.
        LPPRINT=.FALSE.
        LPRFLD=.FALSE.
      ENDIF  ! PrintStatus test
*/
*DC INACTR1
*D GNF0F401.14,15
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT APICFL1_vn45
*//
*//Built by  Alan Grant (hadag) on Fri Nov 27 13:21:01 GMT 1998
*//
*//--------------
*DECLARE CONVEC3C
*//--------------
*I CONVEC3C.548
      REAL MAX_CFL(NPNTS)         ! MAX CFL RATIO OVER A CONVECTING LAYE
C
      REAL MAX_CFL_C(NPNTS)       ! COMPRESSED VERSION OF MAX_CFL
C
*I CONVEC3C.765
      REAL CFL_LIMIT              ! MAX CFL RATIO ALLOWED
*I CONVEC3C.766
      PARAMETER (CFL_LIMIT=1.0)
C
*I API1F405.36
       MAX_CFL(I)=0.0
*I CONVEC3C.1904
        MAX_CFL_C(I)=0.0
*D AJX3F405.56
     &             MAX_CFL_C,L_XSCOMP,L_SDXS,L_CCW,MPARWTR,UD_FACTOR,
*I CONVEC3C.2052
        MAX_CFL(INDEX3(I))=MAX(MAX_CFL(INDEX3(I)),MAX_CFL_C(I))
*I CONVEC3C.2112
C
C SCALE MAX_CFL WITH CAPE SCALE, AND THEN CHECK BELOW WHETHER CFL RATIO
C IS BELOW LIMIT
C
          MAX_CFL(I)=MAX_CFL(I)*FLX_INIT_NEW(I)/FLX_INIT(I)
*I CONVEC3C.2122
C CHECK MAX CFL RATIO FOR POINTS AT WHICH CONVECTION IS TERMINATING
C WORK OUT SCALED MASS FLUX NEEDED TO KEEP CFL RATIO BELOW LIMIT
C
      DO I=1,NPNTS
       IF(BTERM(I))THEN
        MAX_CFL(I)=MAX_CFL(I)*TIMESTEP
        IF(L_CAPE) THEN
         IF(MAX_CFL(I).GT.CFL_LIMIT)THEN
           FLX_INIT_NEW(I)=FLX_INIT_NEW(I)*CFL_LIMIT/MAX_CFL(I)
         ELSE
           FLX_INIT_NEW(I)=FLX_INIT_NEW(I)
         ENDIF
        ELSE
         IF(MAX_CFL(I).GT.CFL_LIMIT)THEN
           FLX_INIT_NEW(I)=FLX_INIT(I)*CFL_LIMIT/MAX_CFL(I)
         ELSE
           FLX_INIT_NEW(I)=FLX_INIT(I)
         ENDIF
        ENDIF
        IF(FLX_INIT_NEW(I).GT.FLXMAX_INIT(I))THEN
          FLX_INIT_NEW(I)=FLXMAX_INIT(I)
        END IF
        MAX_CFL(I)=0.0
       END IF
      END DO
C
*I CONVEC3C.2127
C
C CAPE AND CFL SCALING INCORPORATED INTO FLX_INIT_NEW
C
*I CONVEC3C.2148
      ELSE
C
C IF NOT CAPE CLOSURE SCALE INCREMENTS ETC TO KEEP CFL RATIO BELOW
C LIMIT
C
      DO KT=1,K+1
      DO I=1,NPNTS
       IF(KT.GE.START_LEV(I).AND.BTERM(I))THEN
          IF(KT.EQ.DET_LEV(I))THEN
            DTHBYDT(I,KT)=(DTHBYDT(I,KT) - DTHEF(I))
     *                     *FLX_INIT_NEW(I)/FLX_INIT(I)
            DTHBYDT(I,KT) = DTHBYDT(I,KT) + DTHEF(I)
            DQBYDT(I,KT)=(DQBYDT(I,KT) - DQF(I))
     *                     *FLX_INIT_NEW(I)/FLX_INIT(I)
            DQBYDT(I,KT) = DQBYDT(I,KT) +DQF(I)
            IF(L_MOM) THEN
             DUBYDT(I,KT)=(DUBYDT(I,KT)-DUEF(I))*
     *                    FLX_INIT_NEW(I)/FLX_INIT(I)
             DUBYDT(I,KT)=DUBYDT(I,KT)+DUEF(I)
             DVBYDT(I,KT)=(DVBYDT(I,KT)-DVEF(I))*
     *                    FLX_INIT_NEW(I)/FLX_INIT(I)
             DVBYDT(I,KT)=DVBYDT(I,KT)+DVEF(I)
            ENDIF
          ELSE
            DTHBYDT(I,KT)=DTHBYDT(I,KT)*FLX_INIT_NEW(I)/FLX_INIT(I)
            DQBYDT(I,KT)=DQBYDT(I,KT)*FLX_INIT_NEW(I)/FLX_INIT(I)
            IF(L_MOM) THEN
             DUBYDT(I,KT)=DUBYDT(I,KT)*FLX_INIT_NEW(I)/FLX_INIT(I)
             DVBYDT(I,KT)=DVBYDT(I,KT)*FLX_INIT_NEW(I)/FLX_INIT(I)
            ENDIF
          END IF
            FLX(I,KT)=FLX(I,KT)*FLX_INIT_NEW(I)/FLX_INIT(I)
            PRECIP(I,KT)=PRECIP(I,KT)*FLX_INIT_NEW(I)/FLX_INIT(I)
       END IF
      END DO
      END DO

*//
*//Built by  Alan Grant (hadag) on Fri Nov 27 13:21:03 GMT 1998
*//
*//-------------
*DECLARE CONV23A
*//-------------
*I ARN2F403.11
     &                   MAX_CFL_C,
*I CONV23A.389
      REAL MAX_CFL_C(NPNTS)  ! OUT CFL RATIO
*I CONV23A.390
C
*D ARN2F403.21
     &               TRAPK,TRAEKP1,TRAPKP1,MAX_CFL_C,L_XSCOMP,L_SDXS)

*//
*//Built by  Alan Grant (hadag) on Fri Nov 27 13:21:04 GMT 1998
*//
*//--------------
*DECLARE ENVIRO3A
*//--------------
*D ARN2F403.65
     *                    TRAEK,TRAPK,TRAEKP1,TRAPKP1,
     &                    MAX_CFL_C,L_XSCOMP,L_SDXS)
*I ENVIRO3A.256
      REAL MAX_CFL_C(NPNTS)     ! OUT CFL RATIO
*I ENVIRO3A.371
C
C CALCULATE COURANT NUMBER USING MASS FLUX AT HALF LEVEL
C
          MAX_CFL_C(I)=TEMPRY*(1+EKP14(I))*(1.0-DELTAK(I))*
     &                        (1.0-AMDETK(I))
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID GDR0F406
*/ U.M. 4.6 unix / source code change form / header   version 06/01/99
*/ CODE WRITERS MUST READ THE ACCOMPANYING INSTRUCTIONS FOR THIS BUILD:
*/  - See http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/SOC:-> 1 line description of modification
*/->: fuller description of mod.: purpose, relevant configurations,
*/-> applicable previous releases, dependencies
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y|N]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y|N]
*/ .....................................................................
*/   Author[s]:-> E-mail:-> drobinson@meto.gov.uk
*/ Reviewer[s]:-> E-mail:-> amclayton@meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:-> Global
*/  TESTS RUN BY [PERSON]:-> Dave Robinson
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Re-start dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/
*/  **Existing** decks being changed [with *I, *D, *B directives]
*/ ->
*/
*/  Decks being created or purged [with *DECK, *COMDECK, *PURGEDK]
*/ *......K  Deck name   Section#.vr
*/ ->
*/ ......................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/  ...OR ... ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*/
*/ This modset is only required if running the IAU forecast and
*/ running the Global and Mesoscale in Parallel, ie. only in the
*/ operational suite.
*/
*/ This modset calculates the correct information to go into the
*/ text file used in connection with parallel running.
*/
*DECLARE INCRTIM1
*B INCRTIM1.18
!LL  4.6  05/03/99  Correct calculation of LBC_FC_HRS for IAU runs.
!LL                 D. Robinson.
*D GDR3F405.846
        IF (L_IAU) THEN
          LBC_FC_HRS =
     &    FORECAST_HRS - (MODEL_ANALYSIS_HRS - DATA_MINUS_BASIS_HRS)
        ELSE
          LBC_FC_HRS = FORECAST_HRS - MODEL_ANALYSIS_HRS
        ENDIF
*/
*DECLARE INITTIM1
*B VSB2F404.32
!LL  5.0  05/03/99  Determine forecast hour with respect to T+0.
!LL                 Required in glob-mes parallel running. D. Robinson.
*I INITTIM1.54
*CALL LBC_COUP
*B VSB2F404.88

      IF (L_LBC_COUP) THEN
!       Get forecast time with respect to analysis time.
        IF (L_IAU) THEN
          LBC_FC_HRS =
     &    FORECAST_HRS - (MODEL_ANALYSIS_HRS - DATA_MINUS_BASIS_HRS)
        ELSE
          LBC_FC_HRS = FORECAST_HRS - MODEL_ANALYSIS_HRS
        ENDIF
      ENDIF

*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID GPS0F406
*/ U.M. 4.6 unix / source code change form / header   version 04/01/99
*/Instructions: see http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/SOC: Fix STASH accumulations/means with times list.
*/
*/ Sets st_end_time_code correctly in PRELIM1 for time-processing
*/ diagnostics (*not* time series though) that use a times list
*/ rather than time frequencies.
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]: Paul Selwood         E-mail: pmselwood@meto.gov.uk
*/ Reviewer[s]:-> E-mail:-> @meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:->
*/  TESTS RUN BY [PERSON]:->
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Re-start dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/
*/  **Existing** decks being changed [with *I, *D, *B directives]
*/  PRELIM1
*/
*/  Decks being created or purged [with *DECK, *COMDECK, *PURGEDK]
*/ *......K  Deck name   Section#.vr
*/ ->
*/ ......................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/  ...OR ... ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*//-------------
*DECLARE PRELIM1
*//-------------
*I ABX1F405.2
!   4.6    5/1/99      Correct st_end_time_code when using time
!                      processing                    P.Selwood
*I PRELIM1.92
      INTEGER      IMAX          ! to find max of times-table
      INTEGER      ITIMLST       ! column of times-table
*I ABX1F405.42
          END IF

    ! For the NRECS item an end_time_code needs to be set if we
    ! are dealing with a times table rather than  regular diagn.
    ! This should be the maximum timestep in the time list. The list
    ! should be ready sorted (and thus maximum is last member) but
    ! will run through and find maximum to be on the safe side.

          IMAX = 0
          ITIMLST = -LIST_S(st_freq_code,NRECS+1)

          IF (ITIMLST .GT. 0) THEN      ! List *not* regular
            DO I = 1, ITIM_T(ITIMLST)
              IF (IMAX .LT. ITIM_S(I, ITIMLST)) THEN
                IMAX = ITIM_S(I, ITIMLST)
              END IF
            END DO

            LIST_S(st_end_time_code,NRECS) = IMAX

*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID GBC0F406
*/ U.M. 4.6 unix / source code change form / header   version 06/01/99
*/ CODE WRITERS MUST READ THE ACCOMPANYING INSTRUCTIONS FOR THIS BUILD:
*/  - See http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/SOC: Fix TIMER so that CPU Times are correct with SHMEM_NAM
*/Applies also to vn4.4
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]:-> E-mail:-> bcarruthers@meto.gov.uk
*/ Reviewer[s]:-> E-mail:->
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS: Global, Meso-scale
*/  TESTS RUN BY [PERSON]: Bob Carruthers
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Re-start dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/
*/  **Existing** decks being changed [with *I, *D, *B directives]
*/
*/  TIMER3A
*/
*/  Decks being created or purged [with *DECK, *COMDECK, *PURGEDK]
*/ *......K  Deck name   Section#.vr
*/ ->
*/ ......................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/  ...OR ... ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*DC TIMER3A
*I GPB3F403.124
!LL   4.6       06/04/99  Moved the initial synchronisation in
!LL                       TIMER_OUTPUT to make sure that the
!LL                       data is not overwritten, if PE 0 is getting
!LL                       from the other PE's.
!LL                         Author: Bob Carruthers
*I TIMER3A.913
!
! Ensure that we do not change the output data area on the
! T3E before PE 0 has had a chance to get the data, if that is the
! protocol being used
!
          CALL GC_GSYNC (nproc,info)
*D TIMER3A.933,TIMER3A.934

*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT ASM1F406
*/ U.M. 4.6 unix / source code change form / header   version 08/12/98
*/Instructions: see http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/ SOC: Correct overwriting of U if 4,218 selected but L_MURK false
*/
*/ Prevents serious overwriting of U prognostic if 4,218 selected
*/ but total aerosol fields not selected. Advised for use in ALL
*/ atmosphere runs.
*/ 18/03/99
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]:-> Steve Mullerworth E-mail:-> sdmullerworth@meto.gov.uk
*/ Reviewer[s]:-> E-mail:-> paclark@meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:-> HadCM3
*/  TESTS RUN BY [PERSON]:-> Steve Mullerworth
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Forecast dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/ ......................................................................
*/                ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*DECLARE VISBTY1A
*I APC0F405.119
!LL  4.6  18/03/99  Correct overwriting of U field that occurs if 4,218
!LL                 selected but L_MURK false. S.D.Mullerworth
*I APC0F405.234
      IF (L_MURK) THEN
*D APC0F405.236,VISBTY1A.87
        DO Point=1,P_FIELD
          AEROSOL(Point)=MAX(AEROSOL(Point),AERO0)
        ENDDO
      ENDIF
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID GSM2F406
*/ U.M. 4.6 unix / source code change form / header   version 08/12/98
*/Instructions: see http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/ SOC: Remove most of LSMASK=.TRUE. lines from TSTMSK
*/
*/ This modset can be used in all configurations. It rejects requests
*/ for some unavailable STASH items where before, the request was not
*/ rejected.
*/ TSTMSK initialises LSMASK to TRUE at top, so no other LSMASK=.TRUE.
*/ are required. Some that were removed were bugs that reversed a
*/ preceding setting to false (eg GSS3F401.1462 and ACN2F405.14)
*/ others that were removed were superfluous and confusing - people
*/ making changes were copying the logic and introducing bugs.
*/ 15/01/99
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]:-> Steve Mullerworth E-mail:-> sdmullerworth@meto.gov.uk
*/ Reviewer[s]:-> E-mail:-> @meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:-> HadCM3
*/  TESTS RUN BY [PERSON]:-> S.D.Mullerworth
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Forecast dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/ ......................................................................
*/                ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*DECLARE TSTMSK1
*I OOM1F405.12
!  4.6  15/01/98  Get rid of all the LMASK=.TRUE. after the first.
!                 S.D.Mullerworth
*D GSS3F401.1419,GSS3F401.1424
              END IF
*D GSS3F401.1434,GSS3F401.1436
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1443,GSS3F401.1444
*D GSS3F401.1449,GSS3F401.1451
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1456,GSS3F401.1457
*D GSS3F401.1461,GSS3F401.1462
*D ACN2F405.13,ACN2F405.14
*D GSS3F401.1469,GSS3F401.1470
*D GSS3F401.1476,GSS3F401.1477
*D ASK1F405.36,ASK1F405.37
*D GSS3F401.1481,GSS3F401.1483
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1487,GSS3F401.1488
*D AWO0F405.59,AWO0F405.60
*D AWO0F405.66,AWO0F405.67
*D GSS3F401.1493,GSS3F401.1495
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1502,GSS3F401.1503
*D GSS3F401.1507,GSS3F401.1509
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1597,GSS3F401.1601
            END IF
*D GSS3F401.1671,GSS3F401.1675
              END IF
*D GSS3F401.1679,GSS3F401.1682
        IF (SUM_IOPN.NE.0) THEN
          N2N1=MOD( IOPN(1),100)
*D GSS3F401.1738,GSS3F401.1739
*D GSS3F401.1744,GSS3F401.1746
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1763,GSS3F401.1764
*D GSS3F401.1773,GSS3F401.1776
          IF (SUM_IOPN.NE.0) THEN
            N2N1=MOD( IOPN(1),100)
*D GSS3F401.1834,GSS3F401.1835
*D GSS3F401.1846,GSS3F401.1848
        IF (SUM_IOPN.NE.0) THEN
*D GSS3F401.1864,GSS3F401.1865
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT api0f406
*//
*// mod to cloud scaling for CAPE closure (27/04/99)
*//
*//--------------
*DECLARE CONVEC3C
*//--------------
*I CONVEC3C.2147
!
! SCALE CLOUD FRACTION FOR CAPE CLOSURE
!
*D API1F405.52,API1F405.53
        CCA_2D(I)=CCA_2D(I)+0.06*LOG(FLX_INIT_NEW(I)/FLX_INIT(I))
!
! CHECK SCALED CLOUD FRACTION NOT SMALLER THAN MINIMUM VALUE OR
! GREATER THAN ONE
!

        CCA_2D(I)=MAX(2.0E-5,CCA_2D(I))
        IF(CCA_2D(I).GT.1.0) CCA_2D(I)=1.0
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID GDR1F406
*/
*/ U.M. 4.6 unix / source code change form / header   version 06/01/99
*/ CODE WRITERS MUST READ THE ACCOMPANYING INSTRUCTIONS FOR THIS BUILD:
*/  - See http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/SOC:-> Extra swapbounds for (202,12) - Omega on pressure levels
*/
*/->: fuller description of mod.: purpose, relevant configurations,
*/-> applicable previous releases, dependencies
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]: Dave Robinson E-mail:-> drobinson@meto.gov.uk
*/ Reviewer[s]: Paul Burton E-mail:-> pmburton@meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:-> Global (Stratosphere)
*/  TESTS RUN BY [PERSON]:-> Dave Robinson
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Re-start dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/
*/  **Existing** decks being changed [with *I, *D, *B directives]
*/ ATMDYN1
*/
*/  Decks being created or purged [with *DECK, *COMDECK, *PURGEDK]
*/ *......K  Deck name   Section#.vr
*/ ->
*/ ......................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/  ...OR ... ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*/
*DECLARE ATMDYN1
*B GRB0F405.36
!LL  4.6  13/05/99  Extra swapbounds if processing Omega on
!LL                 pressure levels (202,12). D Robinson.
*I ATMDYN1.537
*IF DEF,MPP
        CALL SWAPBOUNDS (WORK3(1),ROW_LENGTH,P_ROWS,EW_Halo,
     &                   NS_Halo,P_LEVELS)
*ENDIF
*I GSM1F405.564
! Initialise bottom row(s) not used.
         DO I=LAST_U_FLD_PT+1,U_FIELD
           STASHWORK(SI(202,12,im_index)+(K-1)*U_FIELD+(i-1))=0.0
         ENDDO
*I ATMDYN1.594
*IF DEF,MPP
        CALL SWAPBOUNDS(STASHWORK(SI(202,12,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,OMEGA_P_LEVS)
*ENDIF
*/
*/ ---------------------------------------------------------------------

*ID GDR2F406
*/ U.M. 4.6 unix / source code change form / header   version 06/01/99
*/ CODE WRITERS MUST READ THE ACCOMPANYING INSTRUCTIONS FOR THIS BUILD:
*/  - See http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/SOC:-> Remove flush of Unit 6 in U_MODEL.
*/
*/->: fuller description of mod.: purpose, relevant configurations,
*/-> applicable previous releases, dependencies
*/
*/ At 4.5, code was added to flush Unit 6 at the end if each timestep.
*/ It increases the timings in UM runs so is being removed.
*/ This modset is recommended for use in all 4.5 runs.
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]: Dave Robinson E-mail: drobinson@meto.gov.uk
*/ Reviewer[s]: Steve Mullerworth E-mail: sdmullerworth@meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:-> Global/Climate
*/  TESTS RUN BY [PERSON]:-> D. Robinson/S Mullerworth
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Re-start dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/
*/  **Existing** decks being changed [with *I, *D, *B directives]
*/
*/  U_MODEL1
*/
*/  Decks being created or purged [with *DECK, *COMDECK, *PURGEDK]
*/ *......K  Deck name   Section#.vr
*/
*/  None
*/
*/ ......................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/  ...OR ... ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*DECLARE U_MODEL1
*B U_MODEL1.14
!LL  4.6  14/07/99  Remove flush of Unit 6 at end of timestep.
!LL                 D. Robinson
*D GPB0F405.15,18
*/ ---------------------------------------------------------------------
*/
*/ New mod for convection to increase model stability. From Clive Wilson
*/ 30/09/1999
*/
*ID CUMOM
*DECLARE LIFPAR3A
*D LIFPAR3A.237,LIFPAR3A.238
        UPKP1(I) = UPKP1(I) - (0.5*(UEK(I)-UEKP1(I))/(1.0+EKP34(I)))
        VPKP1(I) = VPKP1(I) - (0.5*(VEK(I)-VEKP1(I))/(1.0+EKP34(I)))
*/ ---------------------------------------------------------------------
*ID FFSM_MOS
*/ Rick Rawlins 14 Apr 99
*/ Modset needed to substitute MOS output by similar functionality but
*/ with easier-to-change list of sites.
*/
*/
*/ Changes below accompany a user STASHmaster record for (1,16):
*/ ~frrr/ummods/prestash/FFSM_MOS - output diagnostic is coded as an
*/ integer but it could be better to change to a real (and allow WGDOS
*/ packing).
*/ A first check of the resulting output field looks OK, but needs to be
*/ compared carefully with locations.
*/
*/ Comments in headers needed.
*/ Need to make corresponding changes to the other call of PHY_DIAG
*/ (from ST_MEAN) to maintain a consistent interface.
*/
*/ Note that it makes no sense to mean the MOS_MASK!
*/ Thus input to phy_diag is set to false.
*/ Increase size of fieldsfile of all models (amended WJH for Op. running)
*DECLARE WSTLST1
*I GSS1F400.1059
          IF (ft_unit .eq. 89) PPlen2LkUp(ft_unit)=16384
*DECLARE STASH1
*DELETE GPB5F403.109,GPB2F405.174
                  LENOUT=MAX(LENOUT,MOS_OUTPUT_LENGTH*P_LEVELS,
     &                       glsize(1)*glsize(2))
                  global_LENOUT=MAX(global_LENOUT,
     &                              MOS_OUTPUT_LENGTH*P_LEVELS,
     &                              glsize(1)*glsize(2))
*DECLARE OUTPTL1
*DELETE GPB0F403.3091
            IF ((LIST_S(st_output_code,IREC) .EQ. -89) .AND.
     &          (LIST_S(st_item_code,IREC) .NE. 1      .AND.
     &           LIST_S(st_sect_code,IREC) .NE. 16)) THEN
*DECLARE ST_MEAN1
*I ST_MEAN1.429
     &     MOS_MASK,MOS_MASK_LEN,
*I ST_MEAN1.432
     &     STASHWORK,
*I ST_MEAN1.447
     &     .FALSE.,
*/
*DECLARE ST_DIA21
*B ST_DIA21.88
     &        PT001,
*I ST_DIA21.237
      PT001=SI(  1,16,im_index)
*I ST_DIA21.283
     &     MOS_MASK,MOS_MASK_LEN,
*I ST_DIA21.286
     &     STASHWORK(PT001),
*I ST_DIA21.302
     &     SF(  1,16),
*/
*DECLARE STWORK1A
*I STWORK1A.394
! Hard-wire MOS flag to off for specific FFSM-MOS mask diagnostic (16,1),
! which is required as a field over the whole domain (ie not compressed
! onto the FFSM-MOS mask).
      IF(IS.EQ.16.AND.IM.EQ.1) THEN ! (16,1) = FFSM-MOS mask
         MOS = .FALSE.
      ENDIF
*I GPB0F403.2136
             IF (NUM_LEVS_OUT > 0) THEN
*I STWORK1A.1014
             END IF
*/
*DECLARE PHYDIA1A
*I PHYDIA1A.36
C   Input FFSM-MOS mask on full field
     &  MOS_MASK,MOS_MASK_LEN,
*I PHYDIA1A.37
     &  MOS_MASK_OUT,
*I PHYDIA1A.46
     &  QMOS_MASK,
*I PHYDIA1A.58
*CALL CPPXREF
*I PHYDIA1A.80
     &, MOS_MASK_LEN           !IN  full domain
     &, MOS_MASK(MOS_MASK_LEN) !IN  FFSM-MOS mask (1/0)
*I PHYDIA1A.83
     * QMOS_MASK,     !IN  LOGICAL FLAG FOR MASK OF FFSM-MOS OUTPUT
*B PHYDIA1A.131

      INTEGER
     & MOS_MASK_OUT(P_FIELD)   !OUT  MASK OF FFSM-MOS OUTPUT

*B PHYDIA1A.221
      INTEGER    lrow,lcol  ! local  row,column
      INTEGER    grow,gcol  ! global row,column
      INTEGER    pex,pey    ! x,y coords of processors (0->nproc_x,y -1)
*I PHYDIA1A.631
CL    ITEM 1   FFSM-MOS output mask
C-----------------------------------------------------------------------
      IF(QMOS_MASK) THEN      ! Is STASHflag set?

        DO I=1,P_FIELD         ! over local domain
          MOS_MASK_OUT(I)=0
        ENDDO ! I

        DO II=1,MOS_MASK_LEN   ! = global domain

          IF(MOS_MASK(II).NE.0) THEN     ! only if mask on

            grow=(II-1)/GLOBAL_ROW_LENGTH + 1       ! global row
            gcol=II - (grow-1)*GLOBAL_ROW_LENGTH    ! global column

!  Get local coords and processor for this global position
            CALL GLOBAL_TO_LOCAL_RC(ppx_atm_tall,gcol,grow, ! in
     &                                   pex,pey,lcol,lrow) ! out

            IF(pex+pey*nproc_x.EQ.mype) THEN ! only scatter to this pe
               MOS_MASK_OUT(lcol+(lrow-1)*ROW_LENGTH)=MOS_MASK(II)
            ENDIF !  mype

          ENDIF !   MOS_MASK(I) != 0

        ENDDO ! II=1,MOS_MASK_LEN

      ENDIF ! on test of QMOS_MASK
C-----------------------------------------------------------------------
*/ Not needed for local change, but something similar required for
*/ clarity for any permanent change.
*DECLARE CENVIRDT
*B CENVIRDT.32
!
! NOTE: FILE90 is reserved for Fortran I/O, ie using unit 90, which
!       is open-read only-close with no intervening code or modules
!       that perform any I/O. Hence the unit can be
!       re-used, but only accessed by external environment variable
!       or hard-wired file names, and the file name is not passed
!       through UMUI->INITHIST file route.
*/
*/
*/ Changes to MOSGRID - essentially change the whole thing
*/ For a change for new version, replace MOSGRID1A with MOSGRID2A -
*/ Now however, just overwrite the whole routine!
*DECLARE MOSGRD1A
*DELETE GTS2F400.6067,MOSGRD1A.460
CLL  SUBROUTINE MOSGRID ------------------------------------------------
CLL
CLL    PURPOSE:
CLL
CLL    THIS ROUTINE CREATES AN ARRAY WITH 1'S TO MARK THE MOS GRID
CLL    IN THE ARRAY DIMENSIONS OF THE INPUT GRID. THIS ARRAY IS USED
CLL    AS A MASK IN STASH TO EXTRACT THE MOS SUBGRID FIELDSFILE.
CLL
CLL    The FILE_NAME might well be the concatenation of two sets.
CLL    The first being the standard files, the second being a temporary
CLL    addition. This second set could be less robust than the first
CLL    But read errors are caught and warned. ANY read error jumps out
CLL    of the loop.
CLL
CLL    IF there are no points in the mask  an error will be raised
CLL    IF the namelist file does not open, an error will be raised
CLL    IF both global and elf or neither are set  raise an error
CLL
CLL    The namelist has a station number, and latitude and longitude
CLL    in degrees and decimal fractions.
CLL    The station code is just for external cross checking (the namelis
CLL    is used in following programs to extract single site data and
CLL    gradients) and the latitude and longitude are transferred directl
CLL    to the MOS mask, via the rotational transform if necessary.
CLL
CLL    The set of station positions is read in through a file of
CLL    NAMELISTS such as
CLL     &STATON STN=12345,LAT=54.1234,LON=365.1234, &END
CLL     &STATON STN=23456,LAT=55.1234,LON=364.1234, &END
CLL    THIS Program forces lats to [-90,90], lons to [0,360]
CLL
CLL    This version is an update of the MOS extraction to be used in
CLL    any  model version. There are no "block" arrays now, all the
CLL    positions are read in.
CLL
CLL    There is no limit to the number of stations. each point
CLL    is read in and the mos_mask is set for a 3x3 box around the point
CLL
CLL     AUTHOR:  GIL ROSS           DATE:          13 August 1999
CLL
CLL     CODE VERSION NO: 2.0      DATE 13/08/99
CLL
CLL     PROGRAMMING STANDARD: UM DOC PAPER 3 VERSION 2 (10/8/90)
CLL
CLL     LOGICAL COMPONENTS COVERED: C4
CLL
CLL     PROJECT TASK: C4 (PART OF)
CLL
CLL     EXTERNAL DOCUMENTATION: ?? T.B.A.
CLL
CLL --------------------------------------------------------------------
CLL INTERFACE AND ARGUMENTS: -------------------------------------------
CL
      SUBROUTINE MOSGRID(O_GLOBAL,O_ELF,POLE_LAT,POLE_LON,
     *                  DELTALAT,DELTALON,TOP_LAT,WEST_LON,NLATS,NLONS,
     *                  MOSMAP,MAPSIZ,ICODE,CMESSAGE)
CL
CL----------------------------------------------------------------------
      IMPLICIT NONE
CL
CLL     SUBROUTINE CALLED:

      EXTERNAL LLTOEQ             ! LATLON TO EQUATORIAL GRID TRANSFORM
CL
CLL     ARGUMENT LIST:
CL
      LOGICAL
     * O_GLOBAL     ! LOGICAL TRUE FOR GLOBAL MODEL           INPUT
     *,O_ELF        ! LOGICAL TRUE ELF MODEL                  INPUT
      REAL
     * POLE_LAT     ! ACTUAL LATITUDE OF THE GRID POLE        INPUT
     *,POLE_LON     ! ACTUAL LONGITUDE OF THE GRID POLE       INPUT
     *,DELTALAT     ! LATITUDE STEP BETWEEN LATITUDE ROWS     INPUT
     *,DELTALON     ! LONGITUDE STEP BETWEEN LONGITUDE COLS   INPUT
     *,TOP_LAT      ! MOST N'LY LAT, NEW GRID IF APPROPRIATE  INPUT
     *,WEST_LON     ! MOST W'LY LONG, IN DEG E NEW GRID       INPUT
CL              ALL IN +VE NORTH AND +VE EAST DEGREES.
      INTEGER
     * NLATS        ! NUMBER OF LATITUDE ROWS                 INPUT
     *,NLONS        ! NUMBER OF LONGITUDE COLUMNS             INPUT
      INTEGER
     * MOSMAP(NLONS,NLATS) ! MAP OF 1/0'S FOR MOS BIT MAPMASK OUTPUT
     *,MAPSIZ              ! NUMBER OF 1'S IN OUTPUT ARRAY    OUTPUT
     *,ICODE               ! ERROR RETURN CODE                OUTPUT
      CHARACTER*80
     * CMESSAGE            ! ERROR RETURN MESSAGE             OUTPUT
CL
CL      LOCAL VARIABLES AND PARAMETERS:
CL
      INTEGER IONE
CL
      PARAMETER (IONE = 1)
CL
      REAL ZERO_LAT                              ! LOCAL PP ZERO LAT
      REAL ZERO_LON                              ! LOCAL PP ZERO LON
      REAL PT_LAT,PT_LON                         ! POINT LAT LONS STORES
      INTEGER IA,IB,IC,ID                        ! DO LOOP VARIABLES
      INTEGER LTPLUS,LTMNUS,LTMNS2               ! 3X3 BOX INDICES
      INTEGER LNPLUS,LNMNUS,LNMNS2               ! 3X3 BOX INDICES
CL
      INTEGER IOS                                ! IO Error code
      INTEGER IDEVICE                            ! FTN device number
      PARAMETER (IDEVICE=90)                     ! wired to 90
      CHARACTER*80 FILE_NAME                     ! NAMELIST file name
      INTEGER NUM_STATNS                         ! number of good stns
      INTEGER READ_STATNS                        ! number read in
      INTEGER STN                                ! Station number
                                                 ! whatever code
CL
      REAL LAT,LON                               ! lat and longitude
      NAMELIST /STATON/ STN,LAT,LON
CL
      LOGICAL O_EOD                              ! Logical end of file
      LOGICAL O_EDGE                             ! edge detected
CL
CL ---------------------------------------------------------------------
CL
CL
CL   SETTING LOCAL VARIABLES TO GIVE PP ZERO LATS AND LONS.
CL   +VE DEGREES EAST no longer forced to allow ELF edge detection
CL
      ZERO_LAT = TOP_LAT - DELTALAT
      ZERO_LON = WEST_LON - DELTALON
CL     COMMENTED OUT DEBUGGING STATEMENTS ARE PREFACED BY CZ
CZ       WRITE(6,'(''1  SUBROUTINE MOSGRID'')')
CZ       WRITE(6,'(''0    GLOBAL MODEL ? ..........'',L5)') O_GLOBAL
CZ       WRITE(6,'(''     ELF MODEL ? .............'',L5)') O_ELF
CZ       WRITE(6,'(''0    LATITUDE OF GRID POLE....'',F10.4)') POLE_LAT
CZ       WRITE(6,'(''     LONGITUDE OF GRID POLE...'',F10.4)') POLE_LON
CZ       WRITE(6,'(''0    NORTHMOST LATITUDE.......'',F10.4)') TOP_LAT
CZ       WRITE(6,'(''     ZEROETH   LATITUDE (PP)..'',F10.4)') ZERO_LAT
CZ       WRITE(6,'(''     LATITUDE STEPS...........'',F10.4)') DELTALAT
CZ       WRITE(6,'(''     NUMBER OF LATITUDES......'',I6)')   NLATS
CZ       WRITE(6,'(''0    WESTMOST LONGITUDE.......'',F10.4)') WEST_LON
CZ       WRITE(6,'(''     ZEROETH  LONGITUDE (PP)..'',F10.4)') ZERO_LON
CZ       WRITE(6,'(''     LONGITUDE STEPS..........'',F10.4)') DELTALON
CZ       WRITE(6,'(''     NUMBER OF LONGITUDES.....'',I6)')   NLONS
CL ---------------------------------------------------------------------
CL
CL 1.0 INITIALISATION and LOGIC checking
CL
      ICODE = 0
      CMESSAGE = ' '
      MAPSIZ=0
CL
      IF(O_GLOBAL .AND. O_ELF) THEN
        WRITE(6,'(''1    -------  BOTH GLOBAL AND ELF PICKED -----'')')
         WRITE(6,'(''0    SUBROUTINE MOSGRID ERROR'')')
         MAPSIZ = 1
         ICODE = 1
         CMESSAGE = 'MOSGRID: BOTH GLOBAL AND ELF LOGICALS WERE SET '
         GOTO 99
      ELSE IF(.NOT. (O_GLOBAL .OR. O_ELF)) THEN
        WRITE(6,'(''1    ----- NEITHER GLOBAL NOR ELF PICKED -----'')')
         WRITE(6,'(''0    SUBROUTINE MOSGRID ERROR'')')
         MAPSIZ = 0
         ICODE = 1
         CMESSAGE = 'MOSGRID: NEITHER GLOBAL NOR ELF LOGICALS WERE SET'
         GOTO 99
      ENDIF
CL
CZ    WRITE(6,'(''0    GLOBAL MODEL ? ..........'',L5)')     O_GLOBAL
CZ    WRITE(6,'(''     ELF MODEL ? .............'',L5)')     O_ELF
CZ    WRITE(6,'(''0    ZEROETH   LATITUDE.......'',F10.4)')  ZERO_LAT
CZ    WRITE(6,'(''     LATITUDE STEPS...........'',F10.4)')  DELTALAT
CZ    WRITE(6,'(''     NUMBER OF LATITUDES......'',I6)')     NLATS
CZ    WRITE(6,'(''0    ZEROETH  LONGITUDE.......'',F10.4)')  ZERO_LON
CZ    WRITE(6,'(''     LONGITUDE STEPS..........'',F10.4)')  DELTALON
CZ    WRITE(6,'(''     NUMBER OF LONGITUDES.....'',I6)')     NLONS
CL ---------------------------------------------------------------------
CL
CL     INITIALISING MOSMAP TO ZERO.
CL
CL ---------------------------------------------------------------------
      DO IA = 1, NLATS
          DO IB = 1, NLONS
            MOSMAP(IB,IA) = 0
         ENDDO ! ib
      ENDDO    ! ia
      O_EOD=.FALSE.
      NUM_STATNS=0
      READ_STATNS=0

CL
CL 1.1 Obtain Namelist Filename from Environment Variable
CL
      CALL FORT_GET_ENV( 'FSSSITES', 8, FILE_NAME, 80, ICODE )
      IF (ICODE .NE. 0) THEN
        WRITE (6,*) 'Error reading FSSSITES environment variable'
        GOTO 9999
      END IF

CL Trim the filename to remove end blanks - use TRIM (F90 intrinsic)
      FILE_NAME = TRIM( FILE_NAME )
CL
CL 2.0 Open File
CL
      OPEN (UNIT=IDEVICE,FORM='FORMATTED',FILE=FILE_NAME,
     *      ERR=98,IOSTAT=IOS)
CL
CL 2.1 Loop in an open while loop
CL     Loop is exited by the READ END=2 or
CL                           READ ERR=1 Because this may not be fatal
CL
      DO WHILE (.NOT. O_EOD)
         READ(IDEVICE,STATON,ERR=1,END=2,IOSTAT=IOS)
         READ_STATNS = READ_STATNS + 1
CL
CL  LAT and LON are restricted here to [-90,90] [0,360]
CL  although N and S Poles will be thrown out if Global and
CL  3x3 boxes crossing the edge will be thrown out if ELF
CL
         IF ((LAT .GE. -90.0) .AND. (LAT .LE. 90.0) .AND.
     *       (LON .GE. 0.0)   .AND. (LON .LE. 360.0)) THEN

CL
CL 2.2 Transforming to elf if necessary
CL
            IF (O_GLOBAL) THEN
               PT_LAT = LAT
               PT_LON = LON
            ELSE
               CALL LLTOEQ(LAT,LON,
     *                     PT_LAT,PT_LON,POLE_LAT,POLE_LON,IONE)
CL         BELT AND BRACES - probably unnecessary
               IF (PT_LON .LT. 0.0) PT_LON = PT_LON + 360.0
            ENDIF
CL
CL 2.3 Computing the 3x3 box
CL
CL     THE 3 BY 3 GRID POINT BOXES
CL     AROUND THE STATION POSITION ARE SET IN MOSMAP
CL     using the NW grid point to the position and the 3x3 box around
CL
             LTMNUS = (ZERO_LAT- PT_LAT)/DELTALAT   ! TRUNC NORTHWARDSS
     *                        -0.0001               ! ROUNDING PROTECT
              LTMNUS = -LTMNUS                      ! DELTALT NEGATIVES
               LTPLUS = LTMNUS + 1                  ! GIVES S_WARD ROW
                LTMNS2 = LTMNUS - 1                 ! GIVES N_WARD ROW
             LNMNUS = (PT_LON - ZERO_LON)/DELTALON  ! TRUNC WESTWARDS
     *                          +0.0001             ! ROUNDING PROTECT
               LNPLUS = LNMNUS + 1                  ! GIVES E_WARD COL
                LNMNS2 = LNMNUS - 1                 ! GIVES W_WARD COL
CL
CL 2.3 Global wrap_around for 0 lon
CL
CL            MODULO 360 (INDEXES IN THE RANGE 1 TO NLONS)
CL
            IF (O_GLOBAL) THEN
               LNMNS2 = MOD(LNMNS2,NLONS)
                  IF(LNMNS2 .EQ. 0) LNMNS2 = NLONS
               LNMNUS = MOD(LNMNUS,NLONS)
                  IF(LNMNUS .EQ. 0) LNMNUS = NLONS
               LNPLUS = MOD(LNPLUS,NLONS)
                  IF(LNPLUS .EQ. 0) LNPLUS = NLONS
            ENDIF ! o_global
CL
CL 2.4 Edge detection
CL     Discard any box crossing the edge
CL     For Global this discards 90 N or 90 S points
CL
            O_EDGE=.FALSE.
            IF (LNMNS2 .LT. 1) O_EDGE = .TRUE.
            IF (LNMNS2 .GT. NLONS) O_EDGE = .TRUE.
            IF (LTMNS2 .LT. 1) O_EDGE = .TRUE.
            IF (LTMNS2 .GT. NLATS) O_EDGE = .TRUE.
CL
CL 2.5 Setting the mask
CL
            IF (.NOT. O_EDGE) THEN
               NUM_STATNS = NUM_STATNS + 1
               MOSMAP(LNMNS2,LTMNS2) = 1
                MOSMAP(LNMNS2,LTMNUS) = 1
                 MOSMAP(LNMNS2,LTPLUS) = 1
                  MOSMAP(LNMNUS,LTMNS2) = 1
                   MOSMAP(LNMNUS,LTMNUS) = 1
                    MOSMAP(LNMNUS,LTPLUS) = 1
                     MOSMAP(LNPLUS,LTMNS2) = 1
                      MOSMAP(LNPLUS,LTMNUS) = 1
                       MOSMAP(LNPLUS,LTPLUS) = 1
             ENDIF ! o_edge
         ENDIF     ! lat lon test
      ENDDO        ! do while
    1 CONTINUE
      WRITE(6,'(''1    -------  READ ERROR in NAMELIST -----'')')
      WRITE(6,'(''0    SUBROUTINE MOSGRID ERROR'')')
      WRITE(6,'(''        MOSGRID: MAY NOT BE FATAL'')')
      WRITE(6,'(''        MOSGRID: I/O ERROR CODE........'',I6)') IOS
      WRITE(6,'(''        MOSGRID: NUMBER OF RECORDS READ'',I6)')
     *                              READ_STATNS
      WRITE(6,'(''        MOSGRID: NUMBER OF GOOD RECORDS'',I6)')
     *                              NUM_STATNS
    2 CONTINUE
CL
CL 3.0 Counting the number of points
CL     Zero is a fatal error
CL
      MAPSIZ=0
      DO IC = 1, NLATS
         DO ID = 1, NLONS
          IF(MOSMAP(ID,IC) .NE. 0) MAPSIZ=MAPSIZ+1
         ENDDO  ! id
      ENDDO     ! ic
      IF (MAPSIZ .EQ. 0) THEN
         WRITE(6,'(''1    -------  NO POINTS SET IN MASK  -----'')')
         WRITE(6,'(''0    SUBROUTINE MOSGRID ERROR'')')
         WRITE(6,'(''        MOSGRID: NUMBER OF RECORDS READ'',I6)')
     *                                 READ_STATNS
         WRITE(6,'(''        MOSGRID: NUMBER OF GOOD RECORDS'',I6)')
     *                                 NUM_STATNS
         ICODE = -1
         CMESSAGE = 'MOSGRID: NO POINTS SET IN MOS MASK '
         GOTO 99
      ENDIF ! mapsiz
      GOTO 99
CL
CL 4.0 ERROR RETURNS
CL
   98 CONTINUE    ! from open command jumps
         WRITE(6,'(''1    -------  OPEN ERROR in NAMELIST -----'')')
         WRITE(6,'(''0    SUBROUTINE MOSGRID ERROR'')')
         WRITE(6,'(''        MOSGRID: I/O ERROR CODE........'',I6)') IOS
         MAPSIZ = 0
         ICODE = -1
         CMESSAGE = 'MOSGRID: ERROR OPENING NAMELIST'
   99 CONTINUE
CL
CL 5.0 CLOSE OPEN FILE and RETURN
CL
      CLOSE (IDEVICE)

9999  CONTINUE
      RETURN
CL ---------------------------------------------------------------------
      END
*IDENT mos_can405
*//--------------
*DECLARE MOSES_OPT
*//--------------
*D MOSES_OPT.26
      PARAMETER (CAN_MODEL=3, REX_MODEL=1, TF_MODEL=1)
*ID GSM1F406
*/ U.M. 4.6 unix / source code change form / header   version 08/12/98
*/Instructions: see http://fr0800/umdoc/hegui/t3e4.6.html#chgfinst
*/
*/ SOC: Change TIMER call to prevent barrier hang.
*/
*/ Advised to use with Hydrology 5A (Section 8 Moses I, HadCM3 option)
*/ Strictly only required if using TIMER (LTIMER = .TRUE. in CNTLALL
*/ and CONTCNTL) but has no side effects if not.
*/ Prevents failure when certain PEs have no landpoints (eg on 6x4 pes)
*/ 26/11/98
*/
*/ Has an entry been lodged in the Problem Reporting System? [Y]
*/
*/ THIS CODE IS INTENDED FOR INCLUSION IN THE 4.6 BUILD      [Y]
*/ .....................................................................
*/   Author[s]:-> Steve Mullerworth E-mail:-> sdmullerworth@meto.gov.uk
*/ Reviewer[s]:-> E-mail:-> @meto.gov.uk
*/
*/    "I have checked this change. When provided, the advance design
*/  specification was agreed and adequate, and the new code conforms to
*/  Unified Model standards."
*/
*/  DESIGN SPEC. WAS REVIEWED ON: ......      REVIEWER[S] SIGNATURES
*/                                            ----------------------
*/    DATE CODE REVIEWED: ......
*/  .....................................................................
*/ ANY REFERENCES TO EXTERNAL DOCUMENTS-> instead of design spec.
*/
*/  WILL CHANGES AFFECT ANCILLARY FILES?         [N]
*/  ARE ANY CHANGES TO STASHMASTER FILES NEEDED? [N]
*/  USER INTERFACE ACTION REQUIRED?              [N]
*/
*/  TESTED IN CONFIGURATIONS:-> HadCM3
*/  TESTS RUN BY [PERSON]:-> Cyndy Bunton
*/
*/  WILL THE CHANGES SLOW DOWN THE MODEL?        [N]
*/  -> Further details
*/  CHANGES WILL INCREASE MEMORY CONSUMPTION?    [N]
*/  -> Further details
*/
*/ | Forecast dumps bit compare with those created without the change
*/ V MARK [Y| ] BELOW; leave rest of lines untouched.
*/
*/   Control Code    loses bit comparison
*/   Atmosphere (assuming same science options chosen)   loses b.c.
*/   Ocean       loses bit comparison
*/   Wave        loses bit comparison
*/   Reconfiguration   loses bit comparison
*/   Diagnostics      lose bit comparison
*/ For Y2K compliance checking:
*/ DOES THIS CHANGE INTERACT WITH DATE CALCULATIONS IN ANY WAY? [N]
*/
*/  SECTIONS (TO BE) CHANGED:
*/
*/  SECTIONS (TO BE) DELETED?
*/
*/  NEW SECTIONS?  Fill in form http://www-hc/~hadmk/STASHmaster_change.html,
*/  and give section numbers below:
*/
*/  *DEFS ADDED OR REMOVED:
*/ ......................................................................
*/                ADVANCE DESIGN SPECIFICATION (optional)
*/ ->
*////////////////////////////////////////////////////////////////////////
*DECLARE HEATCP5A
*I ACB2F405.2
!  4.5   11/12/98    TIMER calls changed. S.D.Mullerworth
*D HEATCP5A.113
        CALL TIMER('HEATCAP ',103)
*D HEATCP5A.175
        CALL TIMER('HEATCAP ',104)
*DECLARE SFSNOW2A
*I ARE2F404.490
!  4.5   11/12/98    TIMER calls changed. S.D.Mullerworth
*D AJS1F401.1519
        CALL TIMER('SFSNOW  ',103)
*D AJS1F401.1522
        CALL TIMER('SFSNOW  ',104)
*ID LEAF_N
*/ Modset to reduce the Nitrogen concentraton of the top leaf
*DECLARE SFEXCH5A
*D SFEXCH5A.905
          NL0(L) = 35.0E-3



