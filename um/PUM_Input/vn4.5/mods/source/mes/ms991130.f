*IDENT MS405F
*/
*/Purpose:
*/ Modsets for operational mesoscale model (UK) at vn4.5 (Fortran)
*/
*/   For mod TRANSPOSE include the following library:  $UMDIR/lib/gatscat
*/
*/History:
*/ 29/08/98 Original modsets, based on mods for vn4.4. R Rawlins
*/ 30/11/98 Modification sets ready at release of vn4.5. R Rawlins
*/ 09/04/99 Update for operational implementation. CMT mods to
*/          keep within CFL limits removed. Add GBC0F406, GPS0F406
*/          ASM1F406, GSM2F406 & LONGOUTF. D Robinson
*/ 30/04/99 Update with mods required for new BL/MOSES upgrade.
*/          Remove ARNZ0HMD, ARNMSINT. TEMPID - Increase from 8192
*/          to 12888. Add ARNMXCIN, ARNSICOR, ARNCHISC, ARNSHARP,
*/          LEAF_N and DRCANM01. D Robinson.
*/ 13/05/99 Add GSM1F406. D Robinson.
*/ 19/05/99 Add GDR1F406. D Robinson.
*/ 28/09/99 Update for 3DVAR, Edwards Slingo radiation, and improve timings:
*/          Add AFF1F406, VSB1F406, GDR2F406, TRANSPOSE, DB200199,
*/          MESAERO45, SPCDEG45, ESOPTFIX45.  Amend TEMPID. W Hardy
*/ 21/10/99 Included fix for the problem caused by obs exactly on PE
*/          boundaries: Add AAM1F406. A Maycock.
*/ 23/11/99 Included fix to correct problem with negative aerosol amounts
*/          generated in IAU. Add AFF2F406. B Macpherson
*/
*/Contents:
*/ *IDENT; Purpose
*/ TEMPID     Increase limit of headers for unit 63 = pp3 output.
*/ PRECIP45   Parameter changes in precip scheme (4_3B).
*/ GBC0F406   Fix TIMER so that CPU Times are correct with SHMEM_NAM
*/ GPS0F406   Fix STASH accumulations/means with times list.
*/ ASM1F406   Correct overwriting of U if 4,218 selected but L_MURK false
*/ GSM2F406   Remove most of LSMASK=.TRUE. lines from TSTMSK
*/ LONGOUTF   Control over diagnostic output.
*/ ARNMXCIN   Well-mix convective increments in layers 1 and 2.
*/ ARNSICOR   Set Z_TEMP correctly so temperature and humidity are
*/            interpolated to height Z_OBS_TQ+Z0H above surface.
*/ ARNCHISC   Correct the formula for CHI_S in subroutine KMKHZ
*/ ARNSHARP   Modify A03_6A so stability functions for turbulent mixing
*/            coefficients in stable conditions take "SHARP" form.
*/ LEAF_N     Modset to reduce the Nitrogen concentraton of the top leaf
*/ DRCANM01   Change value of CAN_MODEL from 1 to 3.
*/ GSM1F406   Change TIMER call to prevent barrier hang.
*/ GDR1F406   Extra swapbounds for (12,202) - Omega on P levels.
*/ AFF1F406   Fix IAU for new microphysics
*/ VSB1F406   Various mods for IAU
*/ GDR2F406   Remove flush of Unit 6 in U_MODEL
*/ TRANSPOSE  Replaces the unused cache_bypass by calls to shmem_get_iscatter
*/ DB200199   Neglect scattering in the LA & avoid unnecessary calculation
*/ MESAERO45  Include the effects of aerosols in the mesoscale model.
*/ SPCDEG45   Reduce spatial resolution of E-S radiation calculations.
*/ ESOPTFIX45 Fix to version definition of SBKE3A
*/ AAM1F406   Fix for obs on PE boundary situations
*/ AFF2F406   Fix for negative aerosol amounts from IAU
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID TEMPID
*////////////////////////////////////////////////////////////
*/
*/ built by frjm at 09:49:19 on 22 October 1997
*/ and amended by cfnn on 3/8/99 to correct 12888 to 12288
*/
*////////////////////////////////////////////////////////////
*///////////// start of mod to WSTLST1 /////////////////////////
*DECLARE WSTLST1
*I GSS1F400.1059
          IF (ft_unit .eq. 63) PPlen2LkUp(ft_unit)=12288
*///////////// end of mod to WSTLST1 ///////////////////////////
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT PRECIP45
*/
*/ These are modifications to enable the forecast to be run from scheme
*/ 3B of the precip scheme at version 4.5 (4_3B)
*/ They are simply comdeck changes.
*/
*DECLARE C_LSPMIC
*/ Autoconversion
*D ADM0F405.237,248
        PARAMETER(AUTOLIM_SEA=2.155E-4
     &,           AUTOLIM_LAND=8.621E-4
     &,           AUTORATE_SEA=6.11
     &,           AUTORATE_LAND=3.85)
*/ Vertical advection of ice method
*D ADM0F405.257
     &,           ADV_TYPE=1)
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
*I WSTLST1.185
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
*I ADR1F305.202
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
*IDENT ARNMXCIN
*/
*/ -- These changes are from version 4.5 --
*/
*/     Well-mix, i.e. make uniform, the convective increments in
*/     layers 1 and 2.
*/
*/                                            R.N.B.Smith   22/04/99
*/
*/ =====================================================================
*/  Mods to deck < CONVEC3C > follow ....
*/
*DECLARE CONVEC3C
*/
*I CONVEC3C.583
      INTEGER NWML(NPNTS)         ! Number of layers for which the
!                                 ! convective increments are well
!                                 ! mixed by subroutine MIX_INC
!
*D CONVEC3C.796
     &         DQS_DTH,COR_ENGY,DD_CALL,CALC_3D_CCA,MIX_INC
*B CONVEC3C.883
!
!-----------------------------------------------------------------------
! Set the number of layers (starting from layer 1) for which increments
! are well mixed by subroutine MIX_INC.
!-----------------------------------------------------------------------
!
        NWML(I) = 2
*I CONVEC3C.2273
!
          CALL MIX_INC (NP_FIELD,NPNTS,NCNLV,NLEV,NBL,NWML,
     &                  DTHBYDT,DQBYDT,
     &                  L_MOM,DUBYDT,DVBYDT,
     &                  L_TRACER,NTRA,DTRABYDT,
     &                  PSTAR,DELAK,DELBK,INDEX4)
!
*/
*/       - End of mods to CONVEC3C
*/
*/ =====================================================================
*/  New deck < MIXINC3A > follows ....
*/
*DECK MIXINC3A
*/
*IF DEF,A05_3B,OR,DEF,A05_3C
CLL  SUBROUTINE MIX_INC------------------------------------------------
CLL
CLL  PURPOSE : TO WELL-MIX CONVECTIVE INCREMENTS IN THE BOUNDARY LAYER
CLL
CLL  SUITABLE FOR SINGLE COLUMN MODEL USE
CLL
CLL
CLL  MODEL            MODIFICATION HISTORY FROM MODEL VERSION 3.0:
CLL VERSION  DATE
CLL
CLL  4.4   24/07/97   Subroutine created by R.N.B.Smith
CLL
CLL  PROGRAMMING STANDARDS : UNIFIED MODEL DOCUMENTATION PAPER NO. 4
CLL  VERSION NO. 1
CLL
CLL  LOGICAL COMPONENTS COVERED:
CLL
CLL  SYSTEM TASK : P27
CLL
CLL  DOCUMENTATION : UNIFIED MODEL DOCUMENTATION PAPER P27
CLL
CLL
CLLEND-----------------------------------------------------------------
C
C*L  ARGUMENTS---------------------------------------------------------
C
      SUBROUTINE MIX_INC (NP_FIELD,NPNTS,NCPTS,NLEV,NBL,NWML,
     &                    DTHBYDT,DQBYDT,
     &                    L_MOM,DUBYDT,DVBYDT,
     &                    L_TRACER,NTRA,DTRABYDT,
     &                    PSTAR,DELAK,DELBK,INDEX4)
C
      IMPLICIT NONE
C
C
C----------------------------------------------------------------------
C VECTOR LENGTH AND LOOP COUNTERS
C----------------------------------------------------------------------
C
      INTEGER NP_FIELD            ! LENGTH OF DATA (ALSO USED TO
                                  ! SPECIFY STARTING POINT OF
                                  ! DATA PASSED IN)
C
      INTEGER NPNTS               ! IN Full VECTOR LENGTH
C
      INTEGER NCPTS               ! IN Vector length
C
      INTEGER NLEV                ! IN Number of model levels
C
      INTEGER NBL                 ! IN Number of model layers
C                                 !    potentially in the boundary layer
C
      INTEGER NTRA                ! IN Number of tracer fields
C
      INTEGER I,K,ITRA            ! Loop counters
C
      LOGICAL L_MOM               ! IN Logical switch for inclusion
C                                 !    of convective mixing of momentum
C
      LOGICAL L_TRACER            ! IN Logical switch for inclusion
C                                 !    of convective mixing of tracers
C
C----------------------------------------------------------------------
C VARIABLES WHICH ARE INPUT
C----------------------------------------------------------------------
C
      INTEGER INDEX4(NPNTS)
      INTEGER NWML(NPNTS)         ! IN Number of model layers for which
C                                 !    increments are to be well-mixed.
C
      REAL PSTAR(NP_FIELD)        ! IN SURFACE PRESSURE (Pa)
C
      REAL DELAK(NLEV),           ! IN DIFFERENCE IN HYBRID CO-ORDINATE
     &     DELBK(NLEV)            !    COEFFICIENTS A AND B
                                  !    ACROSS LAYER K
C
C
C----------------------------------------------------------------------
C VARIABLES WHICH ARE INPUT AND OUTPUT
C----------------------------------------------------------------------
C
      REAL DTHBYDT(NP_FIELD,NLEV) ! INOUT
C                                 ! IN  Increment to potential
C                                 !     temperature due to convection
C                                 ! OUT Modified increment
C
      REAL DQBYDT(NP_FIELD,NLEV)  ! INOUT
C                                 ! IN  Increment to mixing ratio
C                                 !     due to convection
C                                 ! OUT Modified increment
C
      REAL DUBYDT(NP_FIELD,NLEV)  ! INOUT
C                                 ! IN  Increment to x-component of
C                                 !     wind due to convection
C                                 ! OUT Modified increment
C
      REAL DVBYDT(NP_FIELD,NLEV)  ! INOUT
C                                 ! IN  Increment to y-component of
C                                 !     wind due to convection
C                                 ! OUT Modified increment
C
      REAL DTRABYDT(NPNTS,NLEV,   ! INOUT
     &              NTRA)         ! IN  Increments to tracers
C                                 !     due to convection
C                                 ! OUT Modified increment
C
C
C----------------------------------------------------------------------
C VARIABLES WHICH ARE LOCALLY DEFINED
C----------------------------------------------------------------------
C
      REAL THSUM(NCPTS)           ! SUMMATION OF INCREMENTS TO
                                  ! POTENTIAL TEMPERATURE DUE TO
                                  ! CONVECTION IN THE VERTICAL,
                                  ! WEIGHTED ACCORDING TO MASS.
C
      REAL QSUM(NCPTS)            ! SUMMATION OF INCREMENTS TO
                                  ! MIXING RATIO DUE TO CONVECTION
                                  ! IN THE VERTICAL, WEIGHTED
                                  ! ACCORDING TO MASS.
C
      REAL USUM(NCPTS)            ! SUMMATION OF INCREMENTS TO
                                  ! X_COMPONENT OF WIND DUE TO
                                  ! CONVECTION IN THE VERTICAL,
                                  ! WEIGHTED ACCORDING TO MASS.
C
      REAL VSUM(NCPTS)            ! SUMMATION OF INCREMENTS TO
                                  ! Y_COMPONENT OF WIND DUE TO
                                  ! CONVECTION IN THE VERTICAL,
                                  ! WEIGHTED ACCORDING TO MASS.
C
      REAL TRASUM(NCPTS)          ! SUMMATION OF INCREMENTS TO
                                  ! TRACERS DUE TO
                                  ! CONVECTION IN THE VERTICAL,
                                  ! WEIGHTED ACCORDING TO MASS.
C
      REAL DELPSUM(NCPTS)         ! Summation of model layer thicknesses
                                  ! with height. (Pa)
C
      REAL DELPK(NCPTS,NBL)       ! DIFFERENCE IN PRESSURE ACROSS A
                                  ! LAYER (Pa)
C
C*----------------------------------------------------------------------
C
CL----------------------------------------------------------------------
CL  Sum up mass weighted rates of change of variables
CL  and layer thicknesses for model layers 1 to NWML.
CL----------------------------------------------------------------------
C
      DO I = 1,NCPTS
        DELPK(I,1) = -DELAK(1) - DELBK(1) * PSTAR(INDEX4(I))
        THSUM(I) = DTHBYDT(INDEX4(I),1) * DELPK(I,1)
        QSUM(I) = DQBYDT(INDEX4(I),1) * DELPK(I,1)
        DELPSUM(I) = DELPK(I,1)
      ENDDO
C
      DO K = 2,NBL
        DO I = 1,NCPTS
          IF (K .LE. NWML(INDEX4(I))) THEN
            DELPK(I,K) = -DELAK(K) - DELBK(K) * PSTAR(INDEX4(I))
            THSUM(I) =
     &        THSUM(I) + DTHBYDT(INDEX4(I),K) * DELPK(I,K)
            QSUM(I) =
     &         QSUM(I) + DQBYDT(INDEX4(I),K) * DELPK(I,K)
            DELPSUM(I) = DELPSUM(I) + DELPK(I,K)
          ENDIF
        ENDDO
      ENDDO
C
CL----------------------------------------------------------------------
CL Reset potential temperature and humidity increments in layers 1 to
CL NWML to mean values over these layers.
CL----------------------------------------------------------------------
C
      DO K = 1,NBL
        DO I = 1,NCPTS
          IF (K .LE. NWML(INDEX4(I))) THEN
            DTHBYDT(INDEX4(I),K) = THSUM(I) / DELPSUM(I)
            DQBYDT(INDEX4(I),K) = QSUM(I) / DELPSUM(I)
          ENDIF
        ENDDO
      ENDDO
C
      IF (L_MOM) THEN
C
CL----------------------------------------------------------------------
CL  Sum up mass weighted rates of change of variables
CL  for model layers 1 to NWML.
CL----------------------------------------------------------------------
C
        DO I = 1,NCPTS
          USUM(I) = DUBYDT(INDEX4(I),1) * DELPK(I,1)
          VSUM(I) = DVBYDT(INDEX4(I),1) * DELPK(I,1)
        ENDDO
C
        DO K = 2,NBL
          DO I = 1,NCPTS
            IF (K .LE. NWML(INDEX4(I))) THEN
              USUM(I) = USUM(I) + DUBYDT(INDEX4(I),K) * DELPK(I,K)
              VSUM(I) = VSUM(I) + DVBYDT(INDEX4(I),K) * DELPK(I,K)
            ENDIF
          ENDDO
        ENDDO
C
CL----------------------------------------------------------------------
CL Reset wind component increments in layers 1 to NWML to mean values
CL over these layers.
CL----------------------------------------------------------------------
C
        DO K = 1,NBL
          DO I = 1,NCPTS
            IF (K .LE. NWML(INDEX4(I))) THEN
              DUBYDT(INDEX4(I),K) = USUM(I) / DELPSUM(I)
              DVBYDT(INDEX4(I),K) = VSUM(I) / DELPSUM(I)
            ENDIF
          ENDDO
        ENDDO
C
      ENDIF  ! L_MOM
C
      IF (L_TRACER) THEN
C
CL----------------------------------------------------------------------
CL  Sum up mass weighted rates of change of each tracer in turn
CL  for model layers 1 to NWML.
CL----------------------------------------------------------------------
C
        DO ITRA = 1,NTRA
          DO I = 1,NCPTS
            TRASUM(I) = DTRABYDT(INDEX4(I),1,ITRA) * DELPK(I,1)
          ENDDO
C
          DO K = 2,NBL
            DO I = 1,NCPTS
              IF (K .LE. NWML(INDEX4(I))) THEN
                TRASUM(I) = TRASUM(I) +
     &                        DTRABYDT(INDEX4(I),K,ITRA) * DELPK(I,K)
              ENDIF
            ENDDO
          ENDDO
C
CL----------------------------------------------------------------------
CL Reset tracer increments in layers 1 to NWML to mean values
CL over these layers.
CL----------------------------------------------------------------------
C
          DO K = 1,NBL
            DO I = 1,NCPTS
              IF (K .LE. NWML(INDEX4(I))) THEN
                DTRABYDT(INDEX4(I),K,ITRA) = TRASUM(I) / DELPSUM(I)
              ENDIF
            ENDDO
          ENDDO
        ENDDO  ! Loop over tracers
      ENDIF  ! L_TRACER
C
      RETURN
      END
*ENDIF
*/
*/            End of deck MIXINC3A
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT ARNSICOR
*/
*/  Set Z_TEMP correctly so that the temperature and humidity are
*/  interpolated to a height Z_OBS_TQ+Z0H above the surface.
*//
*//--------------
*DECLARE SFLINT6A
*//--------------
*D SFLINT6A.141
          Z_TEMP(I) = Z_OBS_TQ + Z0H(I) - Z0M(I)
*I ARN0F405.1843
        DO I=P1,P1+P_POINTS-1
          Z_TEMP(I) = Z_OBS_TQ + Z0H(I) - Z0M_STD(I)
        ENDDO
*/
*/  Pass effective roughness length for momentum into SF_EVAP rather
*/  than standard (flat surface) one.
*//
*//--------------
*DECLARE BDYLYR6A
*//--------------
*D BDYLYR6A.1543
     & PSTAR,RESFS,RESFT_TILE,Z0M_EFF,Z0H,SQ1P5,ST1P5,SIMLT,SMLT,
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT ARNCHISC
*/
*/ -- This change is from version 4.5 but also required at 4.4 --
*/
*/    Correct the formula for CHI_S in subroutine KMKHZ.
*/                                            R.N.B.Smith  27/01/1999
*/
*/ =====================================================================
*//
*//--------------
*DECLARE KMKHZ6A
*//--------------
*D KMKHZ6A.675
     &                  (A_QSM(I,KM1)*DQW - A_DQSDTM(I,KM1)*DTL)
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*IDENT ARNSHARP
*/
*/ -- These changes are from version 4.5 --
*/
*/     Modify the A03_6A scheme so that the stability functions for
*/     the turbulent mixing coefficients in stable conditions take
*/     the "SHARP" form proposed by S.H. Derbyshire.
*/
*/                                            R.N.B.Smith  28/01/1999
*/
*/ =====================================================================
*//
*//--------------
*DECLARE EXCOEF6A
*//--------------
*D ARN0F405.807,ARN0F405.808
            IF (RI(I,K) .LT. 1.0/G0) THEN
              FM = 1.0 - 0.5 * G0 * RI(I,K)
            ELSE
              FM = 1.0 / ( 2.0 * G0 * MAX( RI(I,K) , 1.0E-5 ) )
            END IF
            FM = FM * FM
            FH = FM
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID LEAF_N
*/ Modset to reduce the Nitrogen concentraton of the top leaf
*DECLARE SFEXCH5A
*D SFEXCH5A.905
          NL0(L) = 35.0E-3
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID DRCANM01
*/
*/ Change value of CAN_MODEL from 1 to 3.
*/
*DECLARE MOSES_OPT
*D MOSES_OPT.26
      PARAMETER (CAN_MODEL=3, REX_MODEL=1, TF_MODEL=1)
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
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
*/ ---------------------------------------------------------------------
*/
*/ Fix IAU for new microphysics (valid at vn4.4 or vn4.5)
*ID AFF1F406
*DECLARE IAU1A
*I IAU1A.356
      REAL ZERO_FIELD(P_FIELD,Q_LEVELS)
*B IAU1A.374
        IF (L_LSPICE) THEN
! Mixed phase precip scheme. Define an array of zeros instead
! of using QCF.
          DO J=1,Q_LEVELS
            DO I=1,P_FIELD
              ZERO_FIELD(I,J)=0.0
            END DO
          END DO
! Now call THETL_QT with the zero field
          CALL THETL_QT(
     &      D1(JPSTAR),D1(JTHETA(1)),D1(JQ(1)),D1(JQCL(1)),ZERO_FIELD,
     &      D1(JP_EXNER(1)),AKH,BKH,P_FIELD,P_LEVELS,Q_LEVELS)
! Else the call to THETL_QT does contain the QCF field
        ELSE
*I IAU1A.376
        END IF  ! L_LSPICE
*/
*/ ---------------------------------------------------------------------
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
*ID TRANSPOSE
*/ Replaces the unused cache_bypass by calls to shmem_get_iscatter
*/ NB: shmem_get_iscatter is a special routine which is obtained
*/ by linking in the library $UMDIR/lib/dt_gatscat
*/ The source code (T3E assembler) is available at
*/ ~t11pb/dt_shmem/gat_scat
*/ Paul Burton 23/10/98
*DECLARE SLVTRP3B
*I SLVTRP3B.35
!  4.5   23-10-98   T3E only: Replaced CACHE_BYPASS transpose loops
!                   with calls to the shmem_get_iscatter routine
!                   P.Burton
*I SLVTRP3B.182
      INTEGER
     &  n_UV_vars  ! number of variables in UV array
     &, n_T_R_vars ! number of variables in T_R array

      PARAMETER
     & (n_UV_vars  = 18,
     &  n_T_R_vars = 12)

*D SLVTRP3B.185,186
     &     UV(n_UV_vars,0:N_LAYER,NPD_PROFILE)
     &   , T_R(n_T_R_vars,N_LAYER,NPD_PROFILE)
*I SLVTRP3B.187
*IF DEF,T3E
      INTEGER mype  ! My processor id
*ENDIF
*I SLVTRP3B.194
*IF DEF,T3E

      mype=my_pe()

! We use shmem_get_iscatter to do a local transpose of
! variables, such that the first dimension is N_LAYER
! and the second dimension is N_PROFILE, as this
! better suits the way the algorithm accesses the data.
! (Actually a little more complicated than this as all the
!  variables are copied into a single array, where the first
!  dimension is the variable index, and the second and third
!  dimensions are N_LATER and N_PROFILE)
!
! shmem_get_iscatter allows us to gather data which is
! regularly scattered in an array, and pass it to another
! array (possibly on another processor, although here we
! just send to ourself) in its gathered state.
! This is more efficient (about 20% faster) than a
! straight Fortran copy as it avoids moving the data
! through cache.
!
! The argument list to shmem_get_iscatter is:
!   target  : array to copy to
!   source  : source of the data (contiguous data)
!   wstride : word stride of data within each target block
!   blength : number of words in each block
!   bstride : distance between start of adjacent blocks
!   nblocks : number of blocks
!   pe      : processor that "target" resides on
!
! In this code, a block of data is considered to be a single level
! of data, that is source_array(1:npd_profile,level).
! The "wstride" between words in such a block is the size of the
!   first two dimensions "n_vars*n_layer"
! the "blength" is npd_profile
! the "bstride" is the distance between target array (x,y,z)
! and target_array(x,y+1,z), or "n_vars"
! "nblocks" is the number of layers of data, "n_layers" or
! "n_layers+1" if dimension is (0:n_layers)
! and pe is my local processor id, obtained by calling the inlined
!   intrinisic my_pe() above.

      CALL shmem_get_iscatter( UV(1,0,1),V11,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(2,0,1),V21,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(3,0,1),V31,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(4,0,1),V12,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)

      CALL shmem_get_iscatter( UV(5,0,1),V22,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(6,0,1),V32,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(7,0,1),V13,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(8,0,1),V23,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)

      CALL shmem_get_iscatter( UV(9,0,1),V33,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(10,0,1),U11,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(11,0,1),U21,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(12,0,1),U31,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)

      CALL shmem_get_iscatter( UV(13,0,1),U12,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(14,0,1),U22,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(15,0,1),U32,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(16,0,1),U13,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)

      CALL shmem_get_iscatter( UV(17,0,1),U23,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)
      CALL shmem_get_iscatter( UV(18,0,1),U33,n_UV_vars*(n_layer+1),
     &                         npd_profile,n_UV_vars,n_layer+1,mype)


      CALL shmem_get_iscatter( T_R(1,1,1),T,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(2,1,1),T_STRAT,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(3,1,1),T_CONV,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(4,1,1),R,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)

      CALL shmem_get_iscatter( T_R(5,1,1),R_STRAT,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(6,1,1),R_CONV,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(7,1,1),S_DOWN,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(8,1,1),S_UP,n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)

      CALL shmem_get_iscatter( T_R(9,1,1),S_DOWN_STRAT,
     &                         n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(10,1,1),S_UP_STRAT,
     &                         n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(11,1,1),S_DOWN_CONV,
     &                         n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)
      CALL shmem_get_iscatter( T_R(12,1,1),S_UP_CONV,
     &                         n_T_R_vars*n_layer,
     &                         npd_profile,n_T_R_vars,n_layer,mype)

*ELSE
*I SLVTRP3B.265
*ENDIF
*/ ---------------------------------------------------------------------
*IDENT DB200199
*/
*/ Modset to neglect scattering in the LW and avoid unneceesary
*/ calculation.
*/                     JME 20/01/99
*/
*DECLARE TRPCLM3A
*D TRPCLM3A.270
     &   , CLEAR_SUPPLEMENT, TWO_COEFF_REGION_FAST_LW
*D TRPCLM3A.281,TRPCLM3A.291
      IF (ISOLIR.EQ.IP_SOLAR) THEN
         CALL TWO_COEFF_REGION(IERR
     &      , N_PROFILE, N_LAYER, N_CLOUD_TOP
     &      , I_2STREAM, L_IR_SOURCE_QUAD, N_SOURCE_COEFF
     &      , N_CLOUD_TYPE, FRAC_CLOUD
     &      , I_REGION_CLOUD, FRAC_REGION
     &      , ASYMMETRY_FREE, OMEGA_FREE, TAU_FREE
     &      , ASYMMETRY_CLOUD, OMEGA_CLOUD, TAU_CLOUD
     &      , ISOLIR, SEC_0
     &      , TRANS, REFLECT, TRANS_0, SOURCE_COEFF
     &      , NPD_PROFILE, NPD_LAYER
     &      )
      ELSE
         CALL TWO_COEFF_REGION_FAST_LW(IERR
     &      , N_PROFILE, N_LAYER, N_CLOUD_TOP
     &      , I_2STREAM, L_IR_SOURCE_QUAD, N_SOURCE_COEFF
     &      , N_CLOUD_TYPE, FRAC_CLOUD
     &      , I_REGION_CLOUD, FRAC_REGION
     &      , TAU_FREE, TAU_CLOUD
     &      , ISOLIR
     &      , TRANS, REFLECT, SOURCE_COEFF
     &      , NPD_PROFILE, NPD_LAYER
     &      )
      ENDIF
*DECK TCFFLW3B
*IF DEF,A70_1B
*IF DEF,A01_3A,OR,DEF,A02_3A
!+ Subroutine to calculate coefficients in the two-stream equations.
!
! Method:
!       The basic two-stream coefficients in the differential equations
!       are calculated. These are then used to determine the
!       transmission and reflection coefficients. Coefficients for
!       determining the solar or infra-red source terms are calculated.
!
! Current Owner of Code: J. M. Edwards
!
! History:
!       Version         Date                    Comment
!       x.y             15-01-99                Original Code
!                                               (J. M. Edwards)
!
! Description of Code:
!   FORTRAN 77  with extensions listed in documentation.
!
!- ---------------------------------------------------------------------
      SUBROUTINE TWO_COEFF_FAST_LW(IERR
     &   , N_PROFILE, I_LAYER_FIRST, I_LAYER_LAST
     &   , L_IR_SOURCE_QUAD, TAU
     &   , TRANS, SOURCE_COEFF
     &   , NPD_PROFILE, NPD_LAYER
     &   )
!
!
!
      IMPLICIT NONE
!
!
!     SIZES OF DUMMY ARRAYS.
      INTEGER   !, INTENT(IN)
     &     NPD_PROFILE
!             MAXIMUM NUMBER OF PROFILES
     &   , NPD_LAYER
!             MAXIMUM NUMBER OF LAYERS
!
!     INCLUDE COMDECKS.
*CALL DIMFIX3A
*CALL PRMCH3A
*CALL PRECSN3A
*CALL ERROR3A
*CALL SCFPT3A
!
!
!
!     DUMMY ARGUMENTS.
      INTEGER   !, INTENT(OUT)
     &     IERR
!             ERROR FLAG
      INTEGER   !, INTENT(IN)
     &     N_PROFILE
!             NUMBER OF PROFILES
     &   , I_LAYER_FIRST
!             FIRST LAYER TO PROCESS
     &   , I_LAYER_LAST
!             LAST LAYER TO PROCESS
      LOGICAL   !, INTENT(IN)
     &     L_IR_SOURCE_QUAD
!               USE A QUADRATIC SOURCE FUNCTION
!
!     OPTICAL PROPERTIES OF LAYER:
      REAL      !, INTENT(IN)
     &     TAU(NPD_PROFILE, NPD_LAYER)
!             OPTICAL DEPTH
!
!
!     COEFFICIENTS IN THE TWO-STREAM EQUATIONS:
      REAL      !, INTENT(OUT)
     &     TRANS(NPD_PROFILE, NPD_LAYER)
!             DIFFUSE TRANSMISSION COEFFICIENT
     &   , SOURCE_COEFF(NPD_PROFILE, NPD_LAYER, NPD_SOURCE_COEFF)
!             SOURCE COEFFICIENTS IN TWO-STREAM EQUATIONS
!
!
!     LOCAL VARIABLES.
      INTEGER
     &     I
!             LOOP VARIABLE
     &   , L
!             LOOP VARIABLE
     &   , N_IN
!             NUMBER OF ELEMENTS FOR VECTOR FUNCTION
!
!
!
      DO I=I_LAYER_FIRST, I_LAYER_LAST
        DO L=1, N_PROFILE
          TRANS(L, I)=-1.66E+00*TAU(L, I)
        ENDDO
        DO L=N_PROFILE+1, NPD_PROFILE
          TRANS(L, I)=0.0E+00
        ENDDO
      ENDDO
      N_IN=NPD_PROFILE*(I_LAYER_LAST-I_LAYER_FIRST+1)
*IF DEF,VECTLIB
      CALL EXP_V(N_IN
     &   , TRANS(1, I_LAYER_FIRST), TRANS(1, I_LAYER_FIRST))
*ELSE
      DO I=I_LAYER_FIRST, I_LAYER_LAST
        DO L=1, N_PROFILE
          TRANS(L, I)=EXP(TRANS(L, I))
        ENDDO
      ENDDO
*ENDIF
!
      DO I=I_LAYER_FIRST, I_LAYER_LAST
        DO L=1, N_PROFILE
          SOURCE_COEFF(L, I, IP_SCF_IR_1D)
     &      =(1.0E+00-TRANS(L, I)+SQRT_TOL_MACHINE)
     &      /(1.66E+00*TAU(L, I)+SQRT_TOL_MACHINE)
        ENDDO
      ENDDO
!
      IF (L_IR_SOURCE_QUAD) THEN
        DO I=I_LAYER_FIRST, I_LAYER_LAST
          DO L=1, N_PROFILE
            SOURCE_COEFF(L, I, IP_SCF_IR_2D)
     &        =-(1.0E+00+TRANS(L, I)
     &        -2.0E+00*SOURCE_COEFF(L, I, IP_SCF_IR_1D))
     &        /(1.66E+00*TAU(L, I)+SQRT_TOL_MACHINE)
          ENDDO
        ENDDO
      ENDIF
!
!
!
      RETURN
      END
*ENDIF DEF,A01_3A,OR,DEF,A02_3A
*ENDIF DEF,A70_1B
*DECK TWCFRF3B
*IF DEF,A70_1B
*IF DEF,A01_3A,OR,DEF,A02_3A
C
!+ Subroutine to calculate two-stream coefficients in the regions.
!
! Method:
!	The coefficients for each region are determined and
!       averaged.
!
! Current Owner of Code: J. M. Edwards
!
! History:
!       Version         Date                    Comment
!       4.x             15-05-96                Original Code
!						(J. M. Edwards)
!
! Description of Code:
!   FORTRAN 77  with extensions listed in documentation.
!
!- ---------------------------------------------------------------------
      SUBROUTINE TWO_COEFF_REGION_FAST_LW(IERR
     &   , N_PROFILE, N_LAYER, N_CLOUD_TOP
     &   , I_2STREAM, L_IR_SOURCE_QUAD, N_SOURCE_COEFF
     &   , N_CLOUD_TYPE, FRAC_CLOUD
     &   , I_REGION_CLOUD, FRAC_REGION
     &   , TAU_FREE, TAU_CLOUD
     &   , ISOLIR
     &   , TRANS, REFLECT, SOURCE_COEFF
     &   , NPD_PROFILE, NPD_LAYER
     &   )
!
!
!
      IMPLICIT NONE
!
!
!     SIZES OF DUMMY ARRAYS.
      INTEGER   !, INTENT(IN)
     &     NPD_PROFILE
!             MAXIMUM NUMBER OF PROFILES
     &   , NPD_LAYER
!             MAXIMUM NUMBER OF LAYERS
!
!     INCLUDE COMDECKS.
*CALL DIMFIX3A
*CALL SPCRG3A
*CALL ERROR3A
*CALL CLDREG3A
*CALL STDIO3A
!
!
!
!     DUMMY ARGUMENTS.
      INTEGER   !, INTENT(OUT)
     &     IERR
!             ERROR FLAG
      INTEGER   !, INTENT(IN)
     &     N_PROFILE
!             NUMBER OF PROFILES
     &   , N_LAYER
!             NUMBER OF LAYERS
     &   , N_CLOUD_TOP
!             TOPMOST CLOUDY LAYER
     &   , ISOLIR
!             SPECTRAL REGION
     &   , N_CLOUD_TYPE
!             NUMBER OF TYPES OF CLOUDS
     &   , I_2STREAM
!             TWO STREAM SCHEME
     &   , N_SOURCE_COEFF
!             NUMBER OF SOURCE COEFFICIENTS
!
      INTEGER   !, INTENT(IN)
     &     I_REGION_CLOUD(NPD_CLOUD_TYPE)
!             REGIONS IN WHICH TYPES OF CLOUDS FALL
!
      LOGICAL   !, INTENT(IN)
     &     L_IR_SOURCE_QUAD
!             USE A QUADRATIC SOURCE IN THE INFRA-RED
!
!     OPTICAL PROPERTIES OF LAYER:
      REAL      !, INTENT(IN)
     &     FRAC_CLOUD(NPD_PROFILE, NPD_LAYER, NPD_CLOUD_TYPE)
!             FRACTIONS OF DIFFERENT TYPES OF CLOUDS
     &   , FRAC_REGION(NPD_PROFILE, NPD_LAYER, NPD_REGION)
!             FRACTIONS OF TOTAL CLOUD OCCUPIED BY EACH REGION
     &   , TAU_FREE(NPD_PROFILE, NPD_LAYER)
!             CLEAR-SKY OPTICAL DEPTH
     &   , TAU_CLOUD(NPD_PROFILE, NPD_LAYER, NPD_CLOUD_TYPE)
!             OPTICAL DEPTH
!
!     COEFFICIENTS IN THE TWO-STREAM EQUATIONS:
      REAL      !, INTENT(OUT)
     &     TRANS(NPD_PROFILE, NPD_LAYER, NPD_REGION)
!             DIFFUSE TRANSMISSION COEFFICIENT
     &   , REFLECT(NPD_PROFILE, NPD_LAYER, NPD_REGION)
!             DIFFUSE REFLECTION COEFFICIENT
     &   , SOURCE_COEFF(NPD_PROFILE, NPD_LAYER
     &      , NPD_SOURCE_COEFF, NPD_REGION)
!             SOURCE COEFFICIENTS IN TWO-STREAM EQUATIONS
!
!     LOCAL VARIABLES.
      INTEGER
     &     N_REGION
!             NUMBER OF REGIONS
      INTEGER
     &     I
!             LOOP VARIABLE
     &   , J
!             LOOP VARIABLE
     &   , K
!             LOOP VARIABLE
     &   , L
!             LOOP VARIABLE
     &   , I_REGION
!             LOOP VARIABLE OVER REGIONS
!
!     COEFFICIENTS IN THE TWO-STREAM EQUATIONS:
      REAL      !, INTENT(OUT)
     &     TRANS_TEMP(NPD_PROFILE, NPD_LAYER)
!             TEMPORARY DIFFUSE TRANSMISSION COEFFICIENT
     &   , SOURCE_COEFF_TEMP(NPD_PROFILE, NPD_LAYER, NPD_SOURCE_COEFF)
!             TEMPORARY SOURCE COEFFICIENTS IN TWO-STREAM EQUATIONS
!
!     VARIABLES FOR GATHERING:
      INTEGER
     &     N_LIST
!             NUMBER OF POINTS IN LIST
     &   , L_LIST(NPD_PROFILE)
!             LIST OF COLLECTED POINTS
     &   , LL
      REAL
     &     TAU_GATHERED(NPD_PROFILE, NPD_LAYER)
!             GATHERED OPTICAL DEPTH
     &   , TMP_INV(NPD_PROFILE)
!             TEMPORARY WORK ARRAY
!
!     SUBROUTINES CALLED:
      EXTERNAL
     &     TWO_COEFF_FAST_LW
!
!     CRAY DIRECTIVES FOR THE WHOLE ROUTINE:
!     POINTS ARE NOT REPEATED IN THE INDEXING ARRAY, SO IT IS SAFE
!     TO VECTORIZE OVER INDIRECTLY ADDRESSED ARRAYS.
Cfpp$ NODEPCHK R
!
!
!
!     THIS ROUTINE SHOULD NOT BE USED OUTSIDE THE IR.
      IF (ISOLIR.NE.IP_INFRA_RED) THEN
         WRITE(IU_ERR, '(/A)') '*** Erroneous use of fast code.'
         IERR=I_ERR_FATAL
         RETURN
      ENDIF
!
!     FOR THE TRIPLE OVERLAP THE NUMBER OF REGIONS IS 3.
      N_REGION=3
!
!     DETERMINE THE OPTICAL PROPERTIES OF THE CLEAR-SKY REGIONS OF
!     THE LAYERS.
!
      CALL TWO_COEFF_FAST_LW(IERR
     &   , N_PROFILE, 1, N_LAYER
     &   , L_IR_SOURCE_QUAD, TAU_FREE
     &   , TRANS(1, 1, IP_REGION_CLEAR)
     &   , SOURCE_COEFF(1, 1, 1, IP_REGION_CLEAR)
     &   , NPD_PROFILE, NPD_LAYER
     &   )
      IF (IERR.NE.I_NORMAL) RETURN
      DO I=1, N_LAYER
        DO L=1, N_PROFILE
          REFLECT(L, I, IP_REGION_CLEAR)=0.0E+00
        ENDDO
      ENDDO
!
!
!     NOW DEAL WITH CLOUDS.
!
!     INITIALIZE THE FULL ARRAYS FOR CLOUDY REGIONS.
!
      DO I_REGION=1, N_REGION
         IF (I_REGION.NE.IP_REGION_CLEAR) THEN
            DO I=N_CLOUD_TOP, N_LAYER
               DO L=1, N_PROFILE
                  TRANS(L, I, I_REGION)=0.0E+00
                  REFLECT(L, I, I_REGION)=0.0E+00
               ENDDO
            ENDDO
            DO J=1, N_SOURCE_COEFF
               DO I=N_CLOUD_TOP, N_LAYER
                  DO L=1, N_PROFILE
                     SOURCE_COEFF(L, I, J, I_REGION)=0.0E+00
                  ENDDO
               ENDDO
            ENDDO
!
         ENDIF
!
      ENDDO
!
!
!
!     CONSIDER EACH TYPE OF CLOUD IN TURN, CHECKING WHICH REGION IT
!     CONTRUBUTES TO AND FORM WEIGHTED SUMS OF CLOUD PROPERTIES.
!
      DO K=1, N_CLOUD_TYPE
!
!
!        SET THE REGION IN WHICH CLOUDS OF THIS TYPE ARE INCLUDED.
         I_REGION=I_REGION_CLOUD(K)
!
         DO I=N_CLOUD_TOP, N_LAYER
!
!           FORM A LIST OF POINTS WHERE CLOUD OF THIS TYPE EXISTS
!           ON THIS ROW FOR GATHERING.
            N_LIST=0
            DO L=1, N_PROFILE
               IF (FRAC_CLOUD(L, I, K).GT.0.0E+00) THEN
                  N_LIST=N_LIST+1
                  L_LIST(N_LIST)=L
               ENDIF
            ENDDO
!
!
            IF (N_LIST.GT.0) THEN
!
!              GATHER THE OPTICAL PROPERTIES. THOUGH WE CONSIDER ONLY
!              ONE LAYER AT A TIME THE LOWER ROUTINES WILL OPERATE ON
!              ARRAYS WITH VERTICAL STRUCTURE, SO THE GATHERED ARRAYS
!              ARE TWO-DIMENSIONAL.
!
               DO L=1, N_LIST
                  TAU_GATHERED(L, I)
     &              =TAU_CLOUD(L_LIST(L), I, K)
               ENDDO
!
!
               CALL TWO_COEFF_FAST_LW(IERR
     &            , N_LIST, I, I
     &            , L_IR_SOURCE_QUAD, TAU_GATHERED
     &            , TRANS_TEMP
     &            , SOURCE_COEFF_TEMP
     &            , NPD_PROFILE, NPD_LAYER
     &            )
               IF (IERR.NE.I_NORMAL) RETURN
!
!
               DO L=1, N_LIST
                  LL=L_LIST(L)
                  TRANS(LL, I, I_REGION)=TRANS(LL, I, I_REGION)
     &               +FRAC_CLOUD(LL, I, K)*TRANS_TEMP(L, I)
               ENDDO
               DO J=1, N_SOURCE_COEFF
                  DO L=1, N_LIST
                     LL=L_LIST(L)
                     SOURCE_COEFF(LL, I, J, I_REGION)
     &                  =SOURCE_COEFF(LL, I, J, I_REGION)
     &                  +FRAC_CLOUD(LL, I, K)
     &                  *SOURCE_COEFF_TEMP(L, I, J)
                  ENDDO
               ENDDO
!
            ENDIF
!
         ENDDO
      ENDDO
!
!
!     FINALLY, SCALE THE WEIGHTED SUMS BY THE CLOUD FRACTIONS.
      DO I_REGION=1, N_REGION
         IF (I_REGION.NE.IP_REGION_CLEAR) THEN
            DO I=N_CLOUD_TOP, N_LAYER
!
!              GATHER POINTS WITHIN THIS REGION.
               N_LIST=0
               DO L=1,N_PROFILE
                  IF (FRAC_REGION(L, I, I_REGION).GT.0.0E+00) THEN
                     N_LIST=N_LIST+1
                     L_LIST(N_LIST)=L
                  ENDIF
               ENDDO
               DO L=1, N_LIST
                  LL=L_LIST(L)
                  TMP_INV(L)=1.0E+00/FRAC_REGION(LL, I, I_REGION)
                  TRANS(LL, I, I_REGION)=TRANS(LL, I, I_REGION)
     &               *TMP_INV(L)
               ENDDO
               DO J=1, N_SOURCE_COEFF
                  DO L=1, N_LIST
                     LL=L_LIST(L)
                     SOURCE_COEFF(LL, I, J, I_REGION)
     &                  =SOURCE_COEFF(LL, I, J, I_REGION)
     &                  *TMP_INV(L)
                  ENDDO
               ENDDO
            ENDDO
         ENDIF
      ENDDO
!
!
!
      RETURN
      END
*ENDIF DEF,A01_3A,OR,DEF,A02_3A
*ENDIF DEF,A70_1B
*/ ---------------------------------------------------------------------
*ID MESAERO45
*/
*/ Mod relative to vn4.5 of UM. Won't work at vn4.4.
*/
*/
*/ Mod to include the effects of aerosols in the mesoscale model.
*/ Uses the mmr of aerosol predicted from the mesoscale code for
*/ visibility (Pete Clark's work).
*/ Assumes an urban profile of aerosol components, WCRP no.s 12 and 55
*/ From this urban profile, the percentage by mass for each component
*/ is input in the data statement of SUBROUTINE R2_SET_AEROSOL_FIELD.
*/               S. Cusack    16/06/99
*/
*/
*/
*//-------------
*DECLARE CNTLATM
*//-------------
*/
*I GDR4F405.1
!  5.0 16/06/99  Add Logical switch L_AERO_MESO   S. Cusack
*I VSB1F404.9
     &  ,L_AERO_MESO
*I ADB1F402.818
     & L_AERO_MESO,
*I ADB1F402.819
     & L_AERO_MESO,
*/
*/
*//--------------
*DECLARE INITPHY1
*//--------------
*/
*I ALR3F405.107
!   5.0    16/06/99 Pass mesoscale aerosol logical L_AERO_MESO
!                   to lower levels.                      S. Cusack
*D ALR3F405.108
     &    , L_CLIMAT_AEROSOL, L_USE_SULPC_DIRECT, L_USE_SOOT_DIRECT
     &    , L_AERO_MESO)
*D ALR3F405.109
     &    , L_CLIMAT_AEROSOL, L_USE_SULPC_DIRECT, L_USE_SOOT_DIRECT
     &    , L_AERO_MESO)
*/
*//------------
*DECLARE SPIN3A
*//------------
*/
*I ALR3F405.131
!       4.5         June 1999   Allow aerosol data to be read in if
!                               required by mesoscale model.  S. Cusack
*D ALR3F405.132
     &   , L_USE_SOOT_DIRECT, L_AERO_MESO
*I ADB2F404.1066
     &   , L_AERO_MESO
!             MESOSCALE MODEL AEROSOLS ARE TO BE INCLUDED
*D ADB2F404.1145
      IF (L_CLIMAT_AEROSOL.OR.L_AERO_MESO) THEN
*I ADB1F405.714
!       4.5         June 1999   Allow aerosol data to be read in if
!                               required by mesoscale model.  S. Cusack
*D ALR3F405.175
     &   , L_USE_SOOT_DIRECT, L_AERO_MESO
*I ADB2F404.1256
     &   , L_AERO_MESO
!             MESOSCALE MODEL AEROSOLS ARE TO BE INCLUDED
*D ADB2F404.1335
      IF (L_CLIMAT_AEROSOL.OR.L_AERO_MESO) THEN
*/
*/
*/
*//--------------
*DECLARE RAD_CTL1
*//--------------
*/
*I ALR3F405.18
CLL   5.0  16/06/99  Pass mesoscale aerosol burdens to SW and LW
CLL                  routines.                             S. Cusack
*I ALR3F405.57
     &        D1(JMURK(1)+JS), L_AERO_MESO,
*I ALR3F405.66
     &        D1(JMURK(1)+JS_LOCAL(I)), L_AERO_MESO,
*/
*/
*//-------------
*DECLARE SWRAD3A
*//-------------
*/
*I ASK1F405.276
!  5.0    16/06/99  Include mesoscale aerosol burdens.  S. Cusack
*I ALR3F405.112
     &   , AERO_MESO, L_AERO_MESO
*I ADB1F402.706
     &   , L_AERO_MESO
!             FLAG FOR MESOSCALE MODEL AEROSOL
*I AYY1F404.369
     &   , AERO_MESO(NPD_FIELD, NLEVS)
!             MIXING RATIO OF 'URBAN' AEROSOL OF MESOSCALE MODEL
*I ADB1F402.717
     &   , L_AERO_MESO
*D ADB1F401.1088
      IF (L_AEROSOL.OR.L_AEROSOL_CCN.OR.L_AERO_MESO) THEN
*I ADB1F402.721
     &      , L_AERO_MESO, AERO_MESO
*/
*/
*//------------
*DECLARE FILL3A
*//------------
*/
*I ADB2F404.202
!       5.0             16-06-99                Include mesoscale
!                                               aerosols if required.
!                                                            S. Cusack
*I ADB1F402.158
     &   , L_AERO_MESO, AERO_MESO
*I ADB1F402.180
     &   , L_AERO_MESO
!             FLAG FOR MESOSCALE MODEL AEROSOL
*I ADB1F401.257
     &   , AERO_MESO(NPD_FIELD, NLEVS)
!             MIXING RATIO OF 'URBAN' AEROSOL OF MESOSCALE MODEL
*I ADB2F404.225
      REAL
     &     MESO_FRAC(NPD_AEROSOL_COMPONENT)
!             FRACTION BY MASS OF EACH COMPONENT IN AN URBAN AEROSOL
     &  ,  INV17
*I ADB2F404.247
      DATA MESO_FRAC/0.61,0.17,0.0,0.22,0.0,0.0,0.0/
!
*I ADB2F404.331
! Only use aerosols in the boundary layer for the mesoscale model
      IF (L_AERO_MESO) THEN
        INV17=1./1.7
        DO J=1, N_AEROSOL
          DO I=(NLEVS-N_LEVELS_BL+1),NLEVS
            DO L=1, N_PROFILE
              LG=I_GATHER(L)
! Note that aerosol mass mixing ratios are in units of 1E9 kg/kg
              AEROSOL_MIX_RATIO(L,I,J) = AEROSOL_MIX_RATIO(L,I,J)
     &          + AERO_MESO(LG,NLEVS+1-I)*1E-9*MESO_FRAC(J)*INV17
            ENDDO
          ENDDO
        ENDDO
      ENDIF
*/
*/
*/
*/
*I ALR3F405.99
!       5.0     16/06/99   Include mesoscale aerosol switch when
!                          checking if aerosols are required.  S. Cusack
*I ADB1F402.408
     &   , L_AERO_MESO
*I ADB1F402.410
     &   , L_AERO_MESO
!             LOGICAL TO USE MESOSCALE MODEL AEROSOL
*D ADB1F402.415
         L_AEROSOL=L_USE_SULPC_DIRECT.OR.L_CLIMAT_AEROSOL.OR.
     &                                              L_AERO_MESO
*/
*/
*/*DECLARE GREYK3A
*/*I GREYK3A.329
!      write(6,*)'hello ',L_AEROSOL, N_AEROSOL
!      DO J=1, N_AEROSOL
!        write(6,*)j,I_AEROSOL_PARAMETRIZATION(J),IP_AEROSOL_PARAM_DRY,
!     &         IP_AEROSOL_PARAM_MOIST,AEROSOL_MIX_RATIO(40, 25, J),
!     &                AEROSOL_ABSORPTION(1, J)
!      ENDDO
*//-------------
*DECLARE LWRAD3A
*//-------------
*/
*B LWRAD3A.19
!       5.0     June  1999    Include mesoscale aerosol burdens.
!                                                            S. Cusack
*I ALR3F405.122
     &   , AERO_MESO, L_AERO_MESO
*I ADB1F402.495
     &   , L_AERO_MESO
!             FLAG FOR MESOSCALE MODEL AEROSOL
*I AYY1F404.381
     &   , AERO_MESO(NPD_FIELD, NLEVS)
!             MIXING RATIO OF 'URBAN' AEROSOL OF MESOSCALE MODEL
*I ADB1F402.509
     &   , L_AERO_MESO
*D ADB1F401.558
      IF (L_AEROSOL.OR.L_AEROSOL_CCN.OR.L_AERO_MESO) THEN
*I ADB1F402.513
     &      , L_AERO_MESO, AERO_MESO
*/
*/
*/
*/ END OF MODSET
*/ ---------------------------------------------------------------------
*ID SPCDEG45
*/
*/ For use at UM vn4.5
*/
*/ This mod is used to degrade the spatial resolution of the E-S radiation
*/ calculations. E-S calculations are done at every other point on a
*/ radiation timestep. The radiation quantities are interpolated to
*/ the grid boxes which do not call the E-S code on a radiation timestep.
*/
*/ NOTE: Only for use with E-S radiation code.
*/
*/                                             S. Cusack  24/6/1999
*/
*/
*/
*//-------------
*DECLARE CNTLATM
*//-------------
*/
*B CNTLATM.12
!  5.0 16/06/99  Add logical switch for spatial degradation of
!                E-S radiation calculations.             S. Cusack
*B ASK1F405.22
     &  ,L_SPACE_RAD                 ! controls the use of spatial
                                     ! degradation of radiation calc.
*B ASK1F405.25
     &  L_SPACE_RAD,
*B ASK1F405.26
     &  L_SPACE_RAD,
*/
*/
*//--------------
*DECLARE U_MODEL1
*//--------------
*/
*I GMB1F405.414
!LL  5.0  16/06/99  Create global variables storing ancillary
!LL                 information on spatial degradation of the E-S
!LL                 radiation code.                          S. Cusack
*I U_MODEL1.60
      REAL
     & ES_SPACE_INTERP(P_FIELD,4) ! COEFFS FOR SPATIAL INTERPOLATION
!                                     OF RADIATION QUANTITIES
*I GDR3F405.54
      LOGICAL RAD_MASK(P_FIELD)! MASK FOR RADIATION CALCULATIONS
*I GRR2F305.615
     *     ES_SPACE_INTERP, RAD_MASK,
*I @DYALLOC.3702
     &                  ES_SPACE_INTERP, RAD_MASK,

*/
*//--------------
*DECLARE INITIAL1
*//--------------
*/
*I GRR2F405.4
!LL  5.0  16/06/99  Pass spatial degradation variables to INITDUMP
!LL                 for initialisation.                      S. Cusack
*I GRR2F305.308
     &     ES_SPACE_INTERP, RAD_MASK,
*I @DYALLOC.1734
      REAL         ES_SPACE_INTERP(P_FIELD,4)
      LOGICAL      RAD_MASK(P_FIELD)
*I GSS1F305.543
     &               ES_SPACE_INTERP, RAD_MASK,
*/
*//--------------
*DECLARE INITDUM1
*//--------------
*/
*I GDR6F405.13
!LL   5.0  16/06/99  Pass spatial degradation variables to SETCONA
!LL                  for initialisation.                      S. Cusack
*I GSS1F305.478
     &             ES_SPACE_INTERP, RAD_MASK,
*I INITDUM1.48
      REAL      ES_SPACE_INTERP(P_FIELD,4)
      LOGICAL   RAD_MASK(P_FIELD)
*I ASK1F405.41
     &     ES_SPACE_INTERP, RAD_MASK, L_SPACE_RAD,
*/
*//--------------
*DECLARE SETCONA1
*//--------------
*/
*I ASK2F405.2
!LL   5.0    16/06/99 Initialise the variables used for the spatial
!LL                   degradation of the E-S code.          S. Cusack
*I ASK1F405.44
     &       ES_SPACE_INTERP, RAD_MASK, L_SPACE_RAD,
*I SETCONA1.124
     &       ES_SPACE_INTERP(P_FIELD,4),
!              coeffs for spatial interpolation of radiation quantities
*I ATJ0F403.13
     &,      RAD_MASK(P_FIELD)
     &,      L_SPACE_RAD
*I SETCONA1.147
     &       tempsum,
*I SETCONA1.161
     &       NUM_ROWS, TEMPINT,
*I SETCONA1.162
*IF -DEF,MPP
      INTEGER dummy_datastart(2)  ! set to (1,1)
*ENDIF
*I GDR3F404.28
CL 9. CALCULATE THE COEFFS FOR THE INTERPOLATION OF THE RADIATION
!     QUANTITIES IF SPATIAL DEGRADATION OF THE RADIATION CODE IS ON.
!     Calculate the mask which ensures a chequer-board pattern over
!     the whole domain (and not just for a single PE).
      IF (L_SPACE_RAD) THEN
        NUM_ROWS=(END_P_POINT_NO_HALO-START_POINT_NO_HALO+1)/ROW_LENGTH
*IF DEF,MPP
        CALL COEFFS_DEGRADE(ES_SPACE_INTERP, LAND, EW_Halo,
     &                      START_POINT_NO_HALO,
     &                      at_top_of_LPG, at_base_of_LPG,
     &                      at_left_of_LPG,at_right_of_LPG,
     &                      P_FIELD, ROW_LENGTH, NUM_ROWS)
*ELSE
! Call the COEFFS_DEGRADE routine with the MPP variables
! hardwired to a sensible non-MPP value
! Set all the "at_edge" logicals to .TRUE. and halos to zero
        CALL COEFFS_DEGRADE(ES_SPACE_INTERP, LAND, 0,
     &                      START_POINT_NO_HALO,
     &                      .TRUE.,.TRUE.,.TRUE.,.TRUE.,
     &                      P_FIELD, ROW_LENGTH, NUM_ROWS)
*ENDIF
        DO KK=1,NUM_ROWS
*IF DEF,MPP
          DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
          DO I=1,ROW_LENGTH
*ENDIF
            POINT=START_POINT_NO_HALO-1+I+(KK-1)*ROW_LENGTH
            tempsum=ES_SPACE_INTERP(POINT,1)+ES_SPACE_INTERP(POINT,2)+
     &              ES_SPACE_INTERP(POINT,3)+ES_SPACE_INTERP(POINT,4)
            IF (TEMPSUM.LT.0.1) THEN
              print *,'ERROR WITH COEFFS - NO MATCHING POINTS',POINT,
     &               START_POINT_NO_HALO,ROW_LENGTH,
     &               ES_SPACE_INTERP(POINT,1),ES_SPACE_INTERP(POINT,2),
     &               ES_SPACE_INTERP(POINT,3),ES_SPACE_INTERP(POINT,4)
            ENDIF
          ENDDO
        ENDDO
!        WRITE(6,*)'RAD_MASK'
        TEMPINT=(START_POINT_NO_HALO-1)/ROW_LENGTH-1
        NUM_ROWS=NUM_ROWS+TEMPINT
*IF DEF,MPP
        CALL RAD_DEGRADE_MASK(RAD_MASK, P_FIELD, datastart, Ndim_max,
     &                        START_POINT_NO_HALO-TEMPINT*ROW_LENGTH,
     &                        EW_Halo, ROW_LENGTH, NUM_ROWS)
*ELSE
! Call the RAD_DEGRADE_MASK routine with the MPP variables
! hardwired to a sensible non-MPP value
! Set dummy_datastart to (1,1)
! Set halo size to zero

        dummy_datastart(1)=1
        dummy_datastart(2)=1

        CALL RAD_DEGRADE_MASK(RAD_MASK, P_FIELD, dummy_datastart, 2,
     &                        START_POINT_NO_HALO-TEMPINT*ROW_LENGTH,
     &                        0, ROW_LENGTH, NUM_ROWS)
*ENDIF

!        DO I=1,P_FIELD
!          WRITE(6,*)I,RAD_MASK(I)
!        ENDDO
      ENDIF
!
*/
*/
*//--------------
*DECLARE ATMSTEP1
*//--------------
*/
*I GSM1F405.566
!LL  5.0  16/06/99  Pass spatial degradation variables to ATM_PHYS
!LL                                                         S. Cusack
*I @DYALLOC.471
     &                    ES_SPACE_INTERP, RAD_MASK,
*I ARN1F404.68
      LOGICAL RAD_MASK(P_FIELDDA)
      REAL    ES_SPACE_INTERP(P_FIELDDA,4)
*I @DYALLOC.547
     &              ES_SPACE_INTERP, RAD_MASK,
*/
*/
*//--------------
*DECLARE ATMPHY1
*//--------------
*/
*I GRB0F405.16
!LL   5.0  16/06/99  Pass spatial degradation variables to RAD_CTL
!LL                                                         S. Cusack
*I @DYALLOC.339
     &             ES_SPACE_INTERP, RAD_MASK,
*I ARN1F404.86
      LOGICAL RAD_MASK(P_FIELDDA)
!              A mask which ensures a chequerboard pattern of radiation
!              calculations over the whole domain (not just one PE)
!
      REAL
     &        ES_SPACE_INTERP(P_FIELDDA,4)
!              Coeffs for spatial interpolation of radiation quantities
!
*I @DYALLOC.396
     &             ES_SPACE_INTERP, A_STEP, RAD_MASK,
*/
*/
*//--------------
*DECLARE RAD_CTL1
*//--------------
*/
*I ALR3F405.17
!LL   5.0  16/06/99  Pass in spatial degradation variables. If
!LL                  L_SPACE_RAD is true then use the spatially degraded
!LL                  technique.                                S. Cusack
*I @DYALLOC.3007
     &             ES_SPACE_INTERP, A_STEP, RAD_MASK,
*I ARE2F404.75
     &       A_STEP,    ! Atmospheric timestep number
*I AJS1F401.957
     &     ,ES_SPACE_INTERP(P_FIELDDA,4)
!             Coeffs for spatial interpolation of radiation quantities
*I ARN1F404.126
      LOGICAL RAD_MASK(P_FIELDDA)
!             A mask which ensures a chequerboard pattern of radiation
!             calculations over the whole domain (not just one PE)
*I AAD1F304.93
     &       LW_POINTS, LIST_START(A_LW_SEGMENTS), START_PT,
!              Variables to enable LW to be treated like SW: in terms
!              creating a LIST of points to do a calculation, and also
!              to facilitate segmenting.
     &       INTERP_INDEX,
!              Variable which alternates between 0 and 1 every other
!              radiation timestep
     &       FIRST_DATA_INTERP,
!              The first data point, in data co-ords, which needs to be
!              interpolated on a PE (for use in interpolation routine)
     &       NUM_ROWS,
!              The number of DATA rows on a PE
*/
*/ Set the points at which a radiation calculation is done
*D ARR0F403.5,APBBF401.29
         NUM_ROWS=(LAST_POINT-FIRST_POINT+1)/ROW_LENGTH
         INTERP_INDEX=MOD(INT(A_STEP/A_SW_RADSTEP),2)
!         write(6,*)'CHEQUERBOARD ',INTERP_INDEX,A_STEP,A_SW_RADSTEP,
!     &                 INT(A_STEP/A_SW_RADSTEP)
         IF (L_SPACE_RAD) THEN
           IF (INTERP_INDEX.EQ.0) THEN
             IF (RAD_MASK(FIRST_POINT+EW_Halo)) THEN
               FIRST_DATA_INTERP=0
             ELSE
               FIRST_DATA_INTERP=1
             ENDIF
             DO J=1,NUM_ROWS
*IF DEF,MPP
               DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
               DO I=1,ROW_LENGTH
*ENDIF
                 POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
                 SWITCH(POINT)=((DAY_FRACTION(POINT).GT.0.).AND.
     &                                              RAD_MASK(POINT))
               ENDDO
             ENDDO
           ELSE
             IF (.NOT.RAD_MASK(FIRST_POINT+EW_Halo)) THEN
               FIRST_DATA_INTERP=0
             ELSE
               FIRST_DATA_INTERP=1
             ENDIF
             DO J=1,NUM_ROWS
*IF DEF,MPP
               DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
               DO I=1,ROW_LENGTH
*ENDIF
                 POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
                 SWITCH(POINT)=((DAY_FRACTION(POINT).GT.0.).AND.
     &                                        (.NOT.RAD_MASK(POINT)))
               ENDDO
             ENDDO
           ENDIF
           IF (SF(290,1)) THEN
             DO I=1,P_FIELDDA
               STASHWORK(SI(290,1,im_index)+I-1)=0.
             ENDDO
             DO J=1,NUM_ROWS
*IF DEF,MPP
               DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
               DO I=1,ROW_LENGTH
*ENDIF
                 POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
                 IF (SWITCH(POINT)) THEN
                   STASHWORK(SI(290,1,im_index)+I-1)=1.
                 ENDIF
               ENDDO
             ENDDO
           ENDIF
!
!
!  Fill in arrays to be interpolated with sensible values
           DO I=1,P_FIELD
             NETSW(I)=0.
             STASHWORK(SI(203,1,im_index)+I-1)=0.
           ENDDO
           IF (SF(208,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(208,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(209,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(209,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(204,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(204,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(235,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(235,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(210,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(210,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(211,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(211,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(212,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(212,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(213,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(213,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(219,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(219,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(233,1)) THEN
             DO L=1,P_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(233,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(237,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(237,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(238,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(238,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(225,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(225,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(221,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(221,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(226,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(226,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(223,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(223,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(224,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(224,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(245,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(245,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(246,1)) THEN
             DO I=1,P_FIELD
               STASHWORK(SI(246,1,im_index)+I-1)=0.
             ENDDO
           ENDIF
           IF (SF(241,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(241,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(242,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(242,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(243,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(243,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
           IF (SF(244,1)) THEN
             DO L=1,CLOUD_LEVELS
               DO I=1,P_FIELD
                 STASHWORK(SI(244,1,im_index)+(L-1)*P_FIELD+I-1)=0.
               ENDDO
             ENDDO
           ENDIF
         ELSE   !  NOT DOING THE SPATIAL DEGRADATION
           DO J=1,NUM_ROWS
*IF DEF,MPP
               DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
               DO I=1,ROW_LENGTH
*ENDIF
               POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
               SWITCH(POINT)=DAY_FRACTION(POINT).GT.0.
             ENDDO
           ENDDO
         ENDIF
!
*/
*/
*I RAD_CTL1.594
      IF (L_SPACE_RAD) THEN
*IF DEF,MPP
!   Update halos of output fields (NOTE - not all diagnostics updated,
!   because some are only requested by climate model users who should
!   not use the spatial degradation technique), then interpolate
!   variables to grid boxes which should have, but did not do a
!   radiation calculation.

      CALL SWAPBOUNDS(RADINCS,ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,P_LEVELS+2)
      DO L=1,P_LEVELS+2
        CALL INTERP_FIELD(ES_SPACE_INTERP,RADINCS((L-1)*P_FIELD+1),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDDO
      CALL SWAPBOUNDS(NETSW,ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
      CALL INTERP_FIELD(ES_SPACE_INTERP,NETSW,P_FIELD,
     &                  EW_Halo,START_POINT_NO_HALO,FIRST_DATA_INTERP,
     &                  ROW_LENGTH,NUM_ROWS)
      CALL SWAPBOUNDS(STASHWORK(SI(203,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
      CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(203,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      IF (SF(208,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(208,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(208,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(209,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(209,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(209,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(204,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(204,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(204,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(235,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(235,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(235,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(210,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(210,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(210,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(211,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(211,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(211,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(212,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(212,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(212,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(213,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(213,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(213,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(219,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(219,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(219,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(233,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(233,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,P_LEVELS)
        DO L=1,P_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(233,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(237,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(237,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(237,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(238,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(238,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(238,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(225,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(225,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(225,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(221,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(221,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(221,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(226,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(226,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(226,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(223,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(223,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(223,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(224,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(224,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(224,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(245,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(245,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(245,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(246,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(246,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(246,1,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
      ENDIF
      IF (SF(241,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(241,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(241,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(242,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(242,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(242,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(243,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(243,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(243,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
      IF (SF(244,1)) THEN
        CALL SWAPBOUNDS(STASHWORK(SI(244,1,im_index)),ROW_LENGTH,P_ROWS,
     &                EW_Halo,NS_Halo,CLOUD_LEVELS)
        DO L=1,CLOUD_LEVELS
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(244,1,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDDO
      ENDIF
*ENDIF
!
*/
*/
!
      ENDIF    !  The spatial degradation block
!
*/ Tidy up an inefficient piece of code unrelated to this mod.
*/
*D ARN1F404.127,ARN1F404.135
*I RAD_CTL1.691
      IF (L_RADHEAT) THEN
!!    Calculate the SW heating rates for layers 1 to BL_LEVELS
!!    for A03_6A
        DO LEVEL=1,BL_LEVELS
          DO I=FIRST_POINT,LAST_POINT
            RADHEAT_RATE(I,LEVEL) =
     &         (RADINCS(I+LEVEL*P_FIELD) * COS_ZENITH_ANGLE(I))
     &          / SECS_PER_STEPim(atmos_im)
          END DO
        END DO
      ENDIF
*/
*/
*/ DO THE LW CHANGES NOW.
*/
*/
*/ Set the points at which a radiation calculation is done
*B APBBF401.52
      IF (H_SECT(2).EQ.'03A') THEN
        LW_POINTS = 0
        INTERP_INDEX=MOD(INT(A_STEP/A_LW_RADSTEP),2)
        NUM_ROWS=(LAST_POINT-FIRST_POINT+1)/ROW_LENGTH
        IF (L_SPACE_RAD) THEN
          IF (INTERP_INDEX.EQ.0) THEN
            IF (RAD_MASK(FIRST_POINT+EW_Halo)) THEN
              FIRST_DATA_INTERP=0
            ELSE
              FIRST_DATA_INTERP=1
            ENDIF
            DO J=1,NUM_ROWS
*IF DEF,MPP
              DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
              DO I=1,ROW_LENGTH
*ENDIF
                POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
                IF (RAD_MASK(POINT)) THEN
                  LW_POINTS = LW_POINTS + 1
                  LIST(LW_POINTS)=POINT-FIRST_POINT+1
                ENDIF
              ENDDO
            ENDDO
          ELSE
            IF (.NOT.RAD_MASK(FIRST_POINT+EW_Halo)) THEN
              FIRST_DATA_INTERP=0
            ELSE
              FIRST_DATA_INTERP=1
            ENDIF
            DO J=1,NUM_ROWS
*IF DEF,MPP
              DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
              DO I=1,ROW_LENGTH
*ENDIF
                POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
                IF (.NOT.RAD_MASK(POINT)) THEN
                  LW_POINTS = LW_POINTS + 1
                  LIST(LW_POINTS)=POINT-FIRST_POINT+1
                ENDIF
              ENDDO
            ENDDO
          ENDIF
!
!  Fill in arrays to be interpolated with sensible values
!  RADINCS and OLR have been zeroed above.
          DO I=1,P_FIELD
            STASHWORK(SI(203,2,im_index)+I-1)=0.
          ENDDO
          IF (SF(204,2)) THEN
            DO I=1,P_FIELD
              STASHWORK(SI(204,2,im_index)+I-1)=0.
            ENDDO
          ENDIF
          IF (SF(206,2)) THEN
            DO I=1,P_FIELD
              STASHWORK(SI(206,2,im_index)+I-1)=0.
            ENDDO
          ENDIF
          IF (SF(207,2)) THEN
            DO I=1,P_FIELD
              STASHWORK(SI(207,2,im_index)+I-1)=0.
            ENDDO
          ENDIF
          IF (SF(208,2)) THEN
            DO I=1,P_FIELD
              STASHWORK(SI(208,2,im_index)+I-1)=0.
            ENDDO
          ENDIF
          IF (SF(233,2)) THEN
            DO L=1,P_LEVELS
              DO I=1,P_FIELD
                STASHWORK(SI(233,2,im_index)+(L-1)*P_FIELD+I-1)=0.
              ENDDO
            ENDDO
          ENDIF
          IF (SF(237,2)) THEN
            DO I=1,P_FIELD
              STASHWORK(SI(237,2,im_index)+I-1)=0.
            ENDDO
          ENDIF
          IF (SF(238,2)) THEN
            DO I=1,P_FIELD
              STASHWORK(SI(238,2,im_index)+I-1)=0.
            ENDDO
          ENDIF
        ELSE
          DO J=1,NUM_ROWS
*IF DEF,MPP
            DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
*ELSE
            DO I=1,ROW_LENGTH
*ENDIF
              POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
              LW_POINTS = LW_POINTS + 1
              LIST(LW_POINTS)=POINT-FIRST_POINT+1
            ENDDO
          ENDDO
        ENDIF
!
!
! Now, segment all the LW calculation points
        STEP = LW_POINTS/A_LW_SEGMENTS
        START_PT=JS
        DO I = 1,A_LW_SEGMENTS
          JS=START_PT+LIST((I-1)*STEP+1)-1
          FIRST_POINT = JS+1
          SEG_POINTS = STEP
          IF (I .EQ. A_LW_SEGMENTS) THEN
            SEG_POINTS = LW_POINTS-STEP*(A_LW_SEGMENTS-1)
          END IF
          LIST_START(I)=(I-1)*STEP+1
          DO J=2,SEG_POINTS
            LIST((I-1)*STEP+J)=LIST((I-1)*STEP+J)-LIST(LIST_START(I))+1
          ENDDO
          LIST(LIST_START(I))=1
          JS_LOCAL(I) = JS
          FP_LOCAL(I) = FIRST_POINT
          SP_LOCAL(I) = SEG_POINTS
        ENDDO
      ELSE
*I APBBF401.59
      ENDIF
*D APBBF401.79
        DO I = 1, A_LW_SEGMENTS
*I ADB1F400.337
     &        LIST(LIST_START(I)),
*/
*/
*/
*I RAD_CTL1.879
      IF (L_SPACE_RAD) THEN
*IF DEF,MPP
!   Update halos of output fields (NOTE - not all diagnostics updated,
!   because some are only requested by climate model users who would
!   not use the spatial degradation technique), then interpolate
!   variables to grid boxes which should have, but did not do
!   a radiation calculation.
        CALL SWAPBOUNDS(RADINCS(OFFSET+1), ROW_LENGTH,P_ROWS,
     &                  EW_Halo,NS_Halo,P_LEVELS+1)
        DO L=1,P_LEVELS+1
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &               RADINCS(OFFSET+1+(L-1)*P_FIELD),P_FIELD,EW_Halo,
     &               START_POINT_NO_HALO,FIRST_DATA_INTERP,ROW_LENGTH,
     &               NUM_ROWS)
        ENDDO
        CALL SWAPBOUNDS(OLR,ROW_LENGTH,P_ROWS,EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,OLR,P_FIELD,
     &                  EW_Halo,START_POINT_NO_HALO,FIRST_DATA_INTERP,
     &                  ROW_LENGTH,NUM_ROWS)
        CALL SWAPBOUNDS(STASHWORK(SI(203,2,im_index)),ROW_LENGTH,P_ROWS,
     &                  EW_Halo,NS_Halo,1)
        CALL INTERP_FIELD(ES_SPACE_INTERP,STASHWORK(SI(203,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        IF (SF(204,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(204,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,1)
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(204,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDIF
        IF (SF(206,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(206,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,1)
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(206,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDIF
        IF (SF(207,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(207,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,1)
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(207,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDIF
        IF (SF(208,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(208,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,1)
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(208,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDIF
        IF (SF(233,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(233,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,P_LEVELS)
          DO L=1,P_LEVELS
            CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(233,2,im_index)+(L-1)*P_FIELD),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
          ENDDO
        ENDIF
        IF (SF(237,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(237,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,1)
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(237,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDIF
        IF (SF(238,2)) THEN
          CALL SWAPBOUNDS(STASHWORK(SI(238,2,im_index)),ROW_LENGTH,
     &                  P_ROWS,EW_Halo,NS_Halo,1)
          CALL INTERP_FIELD(ES_SPACE_INTERP,
     &                  STASHWORK(SI(238,2,im_index)),
     &                  P_FIELD,EW_Halo,START_POINT_NO_HALO,
     &                  FIRST_DATA_INTERP,ROW_LENGTH,NUM_ROWS)
        ENDIF
*ENDIF
!
      ENDIF    !  The spatial degradation block
!
*/
*/
*//--------------
*DECLARE LWRAD3A
*//--------------
*/
*I ASK1F405.289
!       5.0     June  1999    Pass in gathering array.   S. Cusack
*I LWRAD3A.44
     &   , I_GATHER
*I AJX0F404.22
      INTEGER   !, INTENT(IN)
     &     I_GATHER(NPD_FIELD)
!             GATHERING ARRAY
*D LWRAD3A.286,LWRAD3A.288
*I ADB2F404.680
     &   , TOTAL_CLOUD(NPD_PROFILE)
*I ADB1F401.534
     &   , SURFACE_DOWN_FLUX_LOCAL(NPD_PROFILE)
     &   , SURF_DOWN_CLR_LOCAL(NPD_PROFILE)
*D LWRAD3A.428,LWRAD3A.433
*D LWRAD3A.632,633
     &   , L_SURFACE_DOWN_FLUX, SURFACE_DOWN_FLUX_LOCAL
     &   , L_SURF_DOWN_CLR, SURF_DOWN_CLR_LOCAL
*/
*/ Need to scatter results back into output arrays
*/
*D LWRAD3A.658
            OLR(I_GATHER(L))=-FLUX_NET(L, 0)
*D LWRAD3A.662
            CLEAR_OLR(I_GATHER(L))=-FLUX_NET_CLEAR(L, 0)
*I LWRAD3A.666
      IF (L_SURFACE_DOWN_FLUX) THEN
         DO L=1, N_PROFILE
            SURFACE_DOWN_FLUX(I_GATHER(L))=SURFACE_DOWN_FLUX_LOCAL(L)
         ENDDO
      ENDIF
      IF (L_SURF_DOWN_CLR) THEN
         DO L=1, N_PROFILE
            SURF_DOWN_CLR(I_GATHER(L))=SURF_DOWN_CLR_LOCAL(L)
         ENDDO
      ENDIF
*D LWRAD3A.671
     &      , I_CLOUD_LW, W_CLOUD, TOTAL_CLOUD
*I LWRAD3A.673
         DO L=1, N_PROFILE
           TOTAL_CLOUD_COVER(I_GATHER(L))=TOTAL_CLOUD(L)
         ENDDO
*D ADB2F404.776
            NET_FLUX_TROP(I_GATHER(L))
*D ADB1F405.375
               DOWN_FLUX_TROP(I_GATHER(L))
*D LWRAD3A.685
            LWOUT(I_GATHER(L), I+1)=(FLUX_NET(L, NLEVS-I)
*D LWRAD3A.692
                CLEAR_HR(I_GATHER(L), I)=(FLUX_NET_CLEAR(L, NLEVS-I)
*D LWRAD3A.700
         LWOUT(I_GATHER(L), 1)=FLUX_NET(L, NLEVS)
*D LWRAD3A.706,LWRAD3A.710
         IF (LAND(I_GATHER(L))) THEN
            LWSEA(I_GATHER(L))=0.0
         ELSE IF (ICE_FRACTION(I_GATHER(L)).LT.TOL_TEST) THEN
            LWSEA(I_GATHER(L))=LWOUT(I_GATHER(L), 1)
            LWOUT(I_GATHER(L), 1)=0.0
*D ADB1F401.578,LWRAD3A.714
            LWSEA(I_GATHER(L))=(1.0E+00-ICE_FRACTION(I_GATHER(L)))*
     &                                                LWSEA(I_GATHER(L))
            LWOUT(I_GATHER(L),1)=LWOUT(I_GATHER(L),1)-LWSEA(I_GATHER(L))
*/
*/
*/-----------------------------------------------------------------
*DECK COFDEG1A
*IF DEF,A01_3A,OR,DEF,A02_3A
*/
*/
!  Purpose: To calculate the coefficients used to interpolate the
!           radiation quantities from neighbouring grid boxes to
!           a grid box where the radiation calculations were not
!           done on a radiation timestep.
!
!  Method:  A bit messy. In a chequer-board pattern, a box which has
!           not done a radiation calculation is surrounded on the N, S,
!           E and W by boxes which have calculated the radiation
!           quantities therefore a coefficient of 0.25 for these four
!           points would seem to be sufficient. However, the land-sea
!           contrast can sometimes be so sharp that we would not wish
!           to interpolate from one grid box to another if their
!           surface types do not match. Furthermore, at the boundary
!           of the DOMAIN halo values do not contain meaningful values,
!           so we do not use them. (The domain boundary problem causes
!           much of the complexity below.)
!
!
!
!  History: Original version   12/5/99
!
!  Author : Stephen Cusack
!
!
      SUBROUTINE COEFFS_DEGRADE(ES_SPACE_INTERP, LAND, EW_Halo,
     &                          START_POINT,
     &                          at_top_of_LPG, at_base_of_LPG,
     &                          at_left_of_LPG,at_right_of_LPG,
     &                          P_FIELD, ROW_LENGTH, P_ROWS)
!
      IMPLICIT NONE
!
      INTEGER   ! INTENT IN
     &     P_FIELD
!            Full length of data on a PE
     &   , ROW_LENGTH
!            No of points per row
     &   , P_ROWS
!            No of p-rows of DATA
     &   , START_POINT
!            first non-polar point of field (misses halo for MPP code)
     &   , EW_Halo
!            Halo size in the EW direction
      REAL
     &     ES_SPACE_INTERP(P_FIELD,4)
!            The coefficients for radiation interpolation
      LOGICAL   ! INTENT IN
     &     LAND(P_FIELD)
!            If true, then grid box is a land point
     &   , at_top_of_LPG    ! Logical variables indicating if this
     &   , at_right_of_LPG  ! processor is at the edge of the Logical
     &   , at_base_of_LPG   ! Processor Grid and should process its edge
     &   , at_left_of_LPG   ! data differently.
!
!
!     Local variables
!
      INTEGER
     &     I, J
!            Simple loop variables
     &   , POINT
      LOGICAL
     &     SURF_MATCH(P_FIELD,4)
!            True if central grid box and its neighbour have same
!            surface type
      REAL
     &     FAC1, FAC2, FAC3, FAC4
!            Factors used for computation of final coefficients
     &   , NUM1, TEMPNUM
!            Temporary storage
!
!  Do not do calculations at northern or southern halo - set the first
!  and last points appropriately.
!
!
*IF -DEF,GLOBAL
      IF (at_left_of_LPG.AND.at_top_of_LPG) THEN
        I=START_POINT+EW_Halo
        SURF_MATCH(I,1)=.FALSE.
        SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
        SURF_MATCH(I,3)=(LAND(I).AND.LAND(I+ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+ROW_LENGTH))
        SURF_MATCH(I,4)=.FALSE.
        DO I=START_POINT+EW_Halo+1,START_POINT+ROW_LENGTH-1-EW_Halo
          SURF_MATCH(I,1)=.FALSE.
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=(LAND(I).AND.LAND(I+ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+ROW_LENGTH))
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=2,P_ROWS
          POINT=START_POINT+(J-1)*ROW_LENGTH+EW_Halo
          SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
          SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
          SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
          SURF_MATCH(POINT,4)=.FALSE.
        ENDDO
        DO J=2,P_ROWS
          DO I=1+EW_Halo,ROW_LENGTH-EW_Halo-1
            POINT=START_POINT+(J-1)*ROW_LENGTH+I
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_top_of_LPG.AND.at_right_of_LPG) THEN
        I=START_POINT+ROW_LENGTH-1-EW_Halo
        SURF_MATCH(I,1)=.FALSE.
        SURF_MATCH(I,2)=.FALSE.
        SURF_MATCH(I,3)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
        SURF_MATCH(I,4)=(LAND(I).AND.LAND(I+ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+ROW_LENGTH))
        DO I=START_POINT+EW_Halo,START_POINT+ROW_LENGTH-2-EW_Halo
          SURF_MATCH(I,1)=.FALSE.
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=(LAND(I).AND.LAND(I+ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+ROW_LENGTH))
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=2,P_ROWS
          POINT=START_POINT-1+(J-1)*ROW_LENGTH+ROW_LENGTH-EW_Halo
          SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
          SURF_MATCH(POINT,2)=.FALSE.
          SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
          SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
        ENDDO
        DO J=2,P_ROWS
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo-1
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_base_of_LPG.AND.at_right_of_LPG) THEN
        I=START_POINT+P_ROWS*ROW_LENGTH-1-EW_Halo
        SURF_MATCH(I,1)=(LAND(I).AND.LAND(I-ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-ROW_LENGTH))
        SURF_MATCH(I,2)=.FALSE.
        SURF_MATCH(I,3)=.FALSE.
        SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        DO I=START_POINT+(P_ROWS-1)*ROW_LENGTH+EW_Halo,
     &       START_POINT+P_ROWS*ROW_LENGTH-2-EW_Halo
          SURF_MATCH(I,1)=(LAND(I).AND.LAND(I-ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-ROW_LENGTH))
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=.FALSE.
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=1,P_ROWS-1
          POINT=START_POINT+J*ROW_LENGTH-1-EW_Halo
          SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
          SURF_MATCH(POINT,2)=.FALSE.
          SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
          SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
        ENDDO
        DO J=1,P_ROWS-1
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo-1
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_base_of_LPG.AND.at_left_of_LPG) THEN
        I=START_POINT+(P_ROWS-1)*ROW_LENGTH+EW_Halo
        SURF_MATCH(I,1)=(LAND(I).AND.LAND(I-ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-ROW_LENGTH))
        SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
        SURF_MATCH(I,3)=.FALSE.
        SURF_MATCH(I,4)=.FALSE.
        DO I=START_POINT+(P_ROWS-1)*ROW_LENGTH+EW_Halo+1,
     &       START_POINT+P_ROWS*ROW_LENGTH-1-EW_Halo
          SURF_MATCH(I,1)=(LAND(I).AND.LAND(I-ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-ROW_LENGTH))
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=.FALSE.
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=1,P_ROWS-1
          POINT=START_POINT+(J-1)*ROW_LENGTH+EW_Halo
          SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
          SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
          SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
          SURF_MATCH(POINT,4)=.FALSE.
        ENDDO
        DO J=1,P_ROWS-1
          DO I=EW_Halo+2,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_top_of_LPG) THEN
        DO I=START_POINT+EW_Halo,START_POINT+ROW_LENGTH-1-EW_Halo
          SURF_MATCH(I,1)=.FALSE.
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=(LAND(I).AND.LAND(I+ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+ROW_LENGTH))
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=2,P_ROWS
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_right_of_LPG)THEN
        DO J=1,P_ROWS
          POINT=START_POINT-1+J*ROW_LENGTH-EW_Halo
          SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
          SURF_MATCH(POINT,2)=.FALSE.
          SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
          SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
        ENDDO
        DO J=1,P_ROWS
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo-1
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_base_of_LPG) THEN
        DO I=START_POINT+(P_ROWS-1)*ROW_LENGTH+EW_Halo,
     &        START_POINT+P_ROWS*ROW_LENGTH-1-EW_Halo
          SURF_MATCH(I,1)=(LAND(I).AND.LAND(I-ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-ROW_LENGTH))
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=.FALSE.
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=1,P_ROWS-1
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_left_of_LPG) THEN
        DO J=1,P_ROWS
          POINT=START_POINT+(J-1)*ROW_LENGTH+EW_Halo
          SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
          SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
          SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
          SURF_MATCH(POINT,4)=.FALSE.
        ENDDO
        DO J=1,P_ROWS
          DO I=EW_Halo+2,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE
        DO J=1,P_ROWS
          DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &           .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ENDIF
!
*ELSE  !  Domain is global
!
      IF (at_top_of_LPG) THEN
        DO I=START_POINT+EW_Halo,START_POINT+ROW_LENGTH-1-EW_Halo
          SURF_MATCH(I,1)=.FALSE.
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=(LAND(I).AND.LAND(I+ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+ROW_LENGTH))
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=2,P_ROWS
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE IF (at_base_of_LPG) THEN
        DO I=START_POINT+(P_ROWS-1)*ROW_LENGTH+EW_Halo,
     &        START_POINT+P_ROWS*ROW_LENGTH-1-EW_Halo
          SURF_MATCH(I,1)=(LAND(I).AND.LAND(I-ROW_LENGTH)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-ROW_LENGTH))
          SURF_MATCH(I,2)=(LAND(I).AND.LAND(I+1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I+1))
          SURF_MATCH(I,3)=.FALSE.
          SURF_MATCH(I,4)=(LAND(I).AND.LAND(I-1)).OR.
     &                  (.NOT.LAND(I).AND..NOT.LAND(I-1))
        ENDDO
        DO J=1,P_ROWS-1
          DO I=EW_Halo+1,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ELSE
        DO J=1,P_ROWS
          DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
            POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
            SURF_MATCH(POINT,1)=(LAND(POINT).AND.LAND(POINT-ROW_LENGTH))
     &           .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT-ROW_LENGTH))
            SURF_MATCH(POINT,2)=(LAND(POINT).AND.LAND(POINT+1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT+1))
            SURF_MATCH(POINT,3)=(LAND(POINT).AND.LAND(POINT+ROW_LENGTH))
     &            .OR.(.NOT.LAND(POINT).AND..NOT.LAND(POINT+ROW_LENGTH))
            SURF_MATCH(POINT,4)=(LAND(POINT).AND.LAND(POINT-1)).OR.
     &                  (.NOT.LAND(POINT).AND..NOT.LAND(POINT-1))
          ENDDO
        ENDDO
      ENDIF
*ENDIF
!
! Now calculate the coefficients for interpolation.
!
      DO J=1,P_ROWS
        DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
          POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
          FAC1=0.
          FAC2=0.
          FAC3=0.
          FAC4=0.
          IF (SURF_MATCH(POINT,1)) THEN
            FAC1=1.0
          ENDIF
          IF (SURF_MATCH(POINT,2)) THEN
            FAC2=1.0
          ENDIF
          IF (SURF_MATCH(POINT,3)) THEN
            FAC3=1.0
          ENDIF
          IF (SURF_MATCH(POINT,4)) THEN
            FAC4=1.0
          ENDIF
          TEMPNUM=FAC1+FAC2+FAC3+FAC4
          IF (TEMPNUM.LT.0.1) THEN
            write(6,*)'ERROR WITH COEFFS - NO MATCHING POINTS',POINT,
     &               ROW_LENGTH,
     &               SURF_MATCH(POINT,1),SURF_MATCH(POINT,2),
     &               SURF_MATCH(POINT,3),SURF_MATCH(POINT,4)
            FAC1=1.
            FAC2=1.
            FAC3=1.
            FAC4=1.
          ENDIF
          NUM1=1./(FAC1+FAC2+FAC3+FAC4)
          ES_SPACE_INTERP(POINT,1)=FAC1*NUM1
          ES_SPACE_INTERP(POINT,2)=FAC2*NUM1
          ES_SPACE_INTERP(POINT,3)=FAC3*NUM1
          ES_SPACE_INTERP(POINT,4)=FAC4*NUM1
        ENDDO
      ENDDO
!
      RETURN
      END
*ENDIF
*/
*/
*/
*/
*/
*/-----------------------------------------------------------------
*DECK RADMSK1A
*IF DEF,A01_3A,OR,DEF,A02_3A
*/
*/
!  Purpose: To create a logical array which has a true chequer-board
!           pattern over the whole DOMAIN (not just the PE).
!
!  Method:  The datastart variable stores the co-ordinate of the
!           top-left grid box of a PE in terms of the DOMAIN
!           co-ordinates.
!           It can be used in conjunction with the co-ordinates of the
!           grid box in terms of the PE to ensure that the whole domain,
!           and not just a single PE, has a chequer-board pattern of
!           radiation calculations.
!
!
!
!  History: Original version   12/5/99
!
!  Author : Stephen Cusack
!
!
      SUBROUTINE RAD_DEGRADE_MASK(RAD_MASK,P_FIELD, datastart, Ndim_max,
     &                            START_POINT, EW_Halo,
     &                            ROW_LENGTH, P_ROWS)
!
      IMPLICIT NONE
!
      INTEGER  ! INTENT IN
     &     P_FIELD
!            Length of input array
     &   , datastart(Ndim_max)
!            position of personal data in global data
!            (set at very high level in control code)
     &   , Ndim_max
!            maximum number of spatial dimensions
     &   , START_POINT
!            first non-polar point of field (misses halo for MPP code)
     &   , EW_Halo
!            Halo size in the EW direction
     &   , ROW_LENGTH
!            The length of a row on the PE (control level)
     &   , P_ROWS
!            The number of DATA rows on the p-grid
!
      LOGICAL  ! INTENT OUT
     &     RAD_MASK(P_FIELD)
!            A chequer-board array of values such that the whole DOMAIN
!            is a consistent chequerboard
!
!
!     Local variables
!
      INTEGER
     &     I, J
!            Simple loop variables
     &   , TEMPINT
!            Temporary storage of intermediate calculation
     &   , POINT
!            Index of point on P_FIELD domain
!
!
! Note that all calculations must be done in the data part of the array,
! and the co-ordinates of such data points are relative to the first
! data point.
! The formula below is a fast method of producing a chequer-board
! pattern over the whole domain.
      DO J=1,P_ROWS
        DO I=1+EW_Halo,ROW_LENGTH-EW_Halo
          POINT=START_POINT-1+I+(J-1)*ROW_LENGTH
          TEMPINT = MOD(MOD(datastart(1)+I-1,2) +
     &                      MOD(datastart(2)+J-1,2),2)
          IF (TEMPINT.GT.0) THEN
            RAD_MASK(POINT)=.TRUE.
          ELSE
            RAD_MASK(POINT)=.FALSE.
          ENDIF
        ENDDO
      ENDDO
!
!
      RETURN
      END
*ENDIF
*/
*/
*/
*/
*/-----------------------------------------------------------------
*DECK INTFLD1A
*IF DEF,A01_3A,OR,DEF,A02_3A
*/
*/
!  Purpose: To interpolate the fields from grid boxes where radiation
!           calculations were performed to grid boxes where the
!           calculations should have been done, but weren't because
!           of spatial degradation of calculations.
!
!  Method:  Quite straightforward. FIRST_DATA_INTERP contains the
!           information on where the first grid box, on the first row,
!           needs interpolation, and from the knowledge of a chequer-
!           board pattern we can locate in a simple arithmetic fashion
!           all points which need interpolation. Note that calculations
!           performed inside data part of the PE only (i.e. not halo).
!
!  History: Original version   12/5/99
!
!  Author : Stephen Cusack
!
!
      SUBROUTINE INTERP_FIELD(ES_SPACE_INTERP,FIELD,FIELD_LEN,EW_Halo,
     &                        FIRST_POINT,FIRST_DATA_INTERP,ROW_LENGTH,
     &                        NUM_ROWS)
!
      IMPLICIT NONE
!
      INTEGER  !  INTENT IN
     &     FIELD_LEN
!            The horizontal length of the input field
     &   , EW_Halo
!            The size of the east-west halo (control level)
     &   , FIRST_POINT
!            The first point excluding northern halo
     &   , ROW_LENGTH
!            The length of a row on the PE (control level)
     &   , NUM_ROWS
!            The number of rows excluding halo and polar rows
     &   , FIRST_DATA_INTERP
!              The first data point, in data co-ords, which needs to be
!              interpolated
!
      REAL  !  INTENT IN
     &     ES_SPACE_INTERP(FIELD_LEN,4)
!            The coefficients for radiation interpolation

      REAL  !  INTENT IN/OUT
     &     FIELD(FIELD_LEN)
!            The field to be interpolated to neighbouring grid boxes
!
!     Local variables
!
      INTEGER
     &     I, J, K
!            Simple loop variables
     &   , POINT
!
!
      DO J=1,NUM_ROWS,2
        DO I=1+EW_Halo-FIRST_DATA_INTERP,ROW_LENGTH-EW_Halo,2
          POINT=FIRST_POINT+I+(J-1)*ROW_LENGTH
!          write(6,*)POINT,FIELD(POINT),ES_SPACE_INTERP(POINT,1),
!     &                                         FIELD(POINT-ROW_LENGTH),
!     &            ES_SPACE_INTERP(POINT,2),FIELD(POINT+1),
!     &            ES_SPACE_INTERP(POINT,3),FIELD(POINT+ROW_LENGTH),
!     &            ES_SPACE_INTERP(POINT,4),FIELD(POINT-1)
          FIELD(POINT)=ES_SPACE_INTERP(POINT,1)*FIELD(POINT-ROW_LENGTH)
     &               + ES_SPACE_INTERP(POINT,2)*FIELD(POINT+1)
     &               + ES_SPACE_INTERP(POINT,3)*FIELD(POINT+ROW_LENGTH)
     &               + ES_SPACE_INTERP(POINT,4)*FIELD(POINT-1)
!          write(6,*)FIELD(POINT)
        ENDDO
      ENDDO
      DO J=2,NUM_ROWS,2
        DO I=1+EW_Halo+FIRST_DATA_INTERP,ROW_LENGTH-EW_Halo,2
          POINT=FIRST_POINT-1+I+(J-1)*ROW_LENGTH
!          write(6,*)POINT,FIELD(POINT),ES_SPACE_INTERP(POINT,1),
!     &                                        FIELD(POINT-ROW_LENGTH),
!     &            ES_SPACE_INTERP(POINT,2),FIELD(POINT+1),
!     &            ES_SPACE_INTERP(POINT,3),FIELD(POINT+ROW_LENGTH),
!     &            ES_SPACE_INTERP(POINT,4),FIELD(POINT-1)
          FIELD(POINT)=ES_SPACE_INTERP(POINT,1)*FIELD(POINT-ROW_LENGTH)
     &               + ES_SPACE_INTERP(POINT,2)*FIELD(POINT+1)
     &               + ES_SPACE_INTERP(POINT,3)*FIELD(POINT+ROW_LENGTH)
     &               + ES_SPACE_INTERP(POINT,4)*FIELD(POINT-1)
!          write(6,*)FIELD(POINT)
        ENDDO
      ENDDO
!
!
!
      RETURN
      END
*ENDIF
*/
*/ ---------------------------------------------------------------------
*ID ESOPTFIX45
*DECLARE SBKE3A
*D APB4F405.79
*IF DEF,A70_1A
*D APB4F405.80
*ENDIF DEF,A70_1A
*/ ---------------------------------------------------------------------
*ID AAM1F406
*////////////////////////////////////////////////////////////
*/
*/ built by frjm at 12:17:17 on 22 October 1999
*/
*////////////////////////////////////////////////////////////
*///////////// start of mod to HINTCF1A /////////////////////////
*DECLARE HINTCF1A
*I ASB1F403.101
CLL  4.5  21/10/99: Fix for problem of obs on a boundary. Adam Maycock
*I HINTCF1A.91
      REAL Tiny
      PARAMETER (Tiny = 1.6E-7)
C     -----------------------------------------------------------
*I HINTCF1A.195
C INCLUDE POSSIBILITY OF OBS BEING ON SOUTHERN OR EASTERN HALO
C BOUNDARIES. (Cannot be on northern or western because of the way
C obs are distributed in RDOBS)
C
C   N.B Value of Tiny is chosen so that observations within
C   approx 1 metre of grid edge are affected.

*I HINTCF1A.198
C         Set I_ROW to 0 if CF1PT is very small.
          IF (CF1PT(JOB) .LT. Tiny) THEN
            I_ROW(JOB) = 0
          END IF
*I HINTCF1A.204
C         Set I_PNT to 0 if CF2PT is very small.
          IF (CF2PT(JOB) .LT. Tiny) THEN
            I_PNT(JOB) = 0
          END IF
*I GDS1F402.646
          CMESSAGE = 'NP1PT(JOB) too big!!'
*D GDS1F402.648
          ICODE=1
*I GDS1F402.650
          CMESSAGE = 'NP1PT(JOB) too small!!'
*D GDS1F402.652
          ICODE=1
        endif

        if(NP2PT(JOB).gt.lasize(1)*lasize(2))then
          CMESSAGE = 'NP2PT(JOB) too big!!'
          write(0,*)'NP2PT(JOB) too big!!',NP2PT(JOB)
          ICODE=1
        endif
        if(NP2PT(JOB).lt.0)then
          CMESSAGE = 'NP2PT(JOB) too small!!'
          write(0,*)'NP2PT(JOB) too small!!',NP2PT(JOB)
          ICODE=1
        endif

        if(NP3PT(JOB).gt.lasize(1)*lasize(2))then
          CMESSAGE = 'NP3PT(JOB) too big!!'
          write(0,*)'NP3PT(JOB) too big!!',NP3PT(JOB)
          ICODE=1
        endif
        if(NP3PT(JOB).lt.0)then
          CMESSAGE = 'NP3PT(JOB) too small!!'
          write(0,*)'NP3PT(JOB) too small!!',NP3PT(JOB)
          ICODE=1
        endif

        if(NP4PT(JOB).gt.lasize(1)*lasize(2))then
          CMESSAGE = 'NP4PT(JOB) too big!!'
          write(0,*)'NP4PT(JOB) too big!!',NP4PT(JOB)
          ICODE=1
        endif
        if(NP4PT(JOB).lt.0)then
          CMESSAGE = 'NP4PT(JOB) too small!!'
          write(0,*)'NP4PT(JOB) too small!!',NP4PT(JOB)
          ICODE=1
*///////////// end of mod to HINTCF1A ///////////////////////////
*/ ---------------------------------------------------------------------
*ID AFF2F406
*DECLARE IAU1A
*B IAU1A.32
CLL  4.6   15/11/99   Restrict aerosol within limits (B Macpherson)
*I IAU1A.316
*CALL C_PI
*CALL C_VISBTY
*I VSB3F405.147
      D1(JMURK(LEVEL)-1+J) = MIN(MAX(AERO0,D1(JMURK(LEVEL)-1+J)),
     &                                                     AEROMAX)
*/
*/ ---------------------------------------------------------------------
