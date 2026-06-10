*IDENT BOUNDSFIX
*/
*/ General fixes necessary for bounds checking vn4.5 code.
*/ Tested on HadCM3 and FAMOUS
*/
*/ Added some new fixes when testing code recently PJV 23/3/2023
*/ And added further fixes for MOSES1 scheme       PJV 9/7/2024
*/
*/ These fixes are all from Paul Valdes coupled_bugs4.
*/ 	Annette Osprey 11-Sep-2006
*/
*/
*/   For some unknown reason, with some combinations of stash/input
*/   dumps, the reconfiguration gives a variable which has undefined
*/   (i.e. 0) stashcode. This causes a bounds error. Not too sure
*/   about solution since the new if statements means that no space
*/   is allocated for these mysterious stash variables which may be
*/   OK but ...... (PJV)
*/
*DECLARE INANCA1A
*I GRB4F305.223
        if (stashancil(i).gt.0) then
*I GRB4F305.232
        end if
*I INANCA1A.655
        if (stashancil(i).gt.0) then
*I GDR8F400.95
        end if
*I ADR1F304.115
        if (fileancil(i).gt.0) then
*I INANCA1A.701
        end if
*/
*/
*/   This is a real bounds error problem but dont fully
*/   understand. In PP files, level dependent constants are
*/   defined with a second dimension 4 within subroutine
*/   initpp but the calling argument suggests that they
*/   should be dimensioned 1 for ocean pp files. Simple
*/   correction stops bounds error. (PJV)
*/
*DECLARE INITPP1A
*D INITPP1A.98
      PP_FIXHD(112)=
     : MIN(LEN2_LEVDEPC,PP_LEN2_LEVDEPC)
*D INITPP1A.136
      DO 5 II=1,LEN1_LEVDEPC*
     :    MIN(LEN2_LEVDEPC,PP_LEN2_LEVDEPC)
*/
*/
*/   The FFT routine FOURIER passes array arguments to FTRANS in the
*/   f77 style by the starting array element only. FTRANS accesses
*/   beyond the dimensions of the dummy array (which causes bounds
*/   error), but refers to element of the actual array in FOURIER
*/   (presumably at the appropriate place).
*/   So just define all as assumed-size arrays in FTRANS. (AO)
*/
*DECLARE FOURIE3A
*D PXORDER.17,21
      REAL A(*),     ! First real input vector
     &     B(*),
     &     C(*),     ! First real output vector
     &     D(*),
     &     TRIGS(*)  ! Precalculated list of sines & cosines
*/
*/  A bit of a non-problem but if the model is about to crash with
*/  negative pressure/theta, then code goes a bit wrong
*/
*DECLARE QSAT2B
*I QSAT2B.524
      IF (ITABLE.LT.0) THEN
         ITABLE=1
         ATABLE=0.0
      ELSE IF (ITABLE.GT.N) THEN
         ITABLE=N
         ATABLE=1.0
      END IF
*I QSAT2B.1040
      IF (ITABLE.LT.0) THEN
         ITABLE=1
         ATABLE=0.0
      ELSE IF (ITABLE.GT.N) THEN
         ITABLE=N
         ATABLE=1.0
      END IF
*/
*/    Next lot of updates are changing message string to 80 instead of 256
*/
*DECLARE STOCGT1
*D STOCGT1.55
      CHARACTER*80
*DECLARE INITCTL1
*D @DYALLOC.1443
      CHARACTER*80
*DECLARE RESETAT1
*D @DYALLOC.3200
      CHARACTER*80 CMESSAGE            ! OUT - error message
*DECLARE SETEXNE1
*D @DYALLOC.3232
      CHARACTER*80 CMESSAGE          ! OUT: Error return message
*DECLARE SETLSCL1
*D @DYALLOC.3256
      CHARACTER*80 CMESSAGE          ! OUT: Error return message
*DECLARE OCNSTEP1
*D OCNSTEP1.33
      CHARACTER*80 CMESSAGE   ! OUT message accompanying return code
*DECLARE INITCTL1
*D GSM2F403.302
      CHARACTER*80
*DECLARE INANCA1A
*D INANCA1A.126
      CHARACTER*80
*D INANCA1A.667,668
          CMESSAGE='INANCILA: updating for ancil but no space in D1'
*/
*/    Not really a bug but tidying up a write statement
*/
*DECLARE INACTR1
*D GNF0F401.15
        WRITE(6,'(a)') 'OPEN: 3: '//trim(FILE)//': FILE EXISTS'
*DECLARE DUMPCTL1
*D GKR4F403.5
      CHARACTER*(*) tmpfname    ! IN  - Name of file to be written
*DECLARE EREPORT1
*D EREPORT1.29
      CHARACTER*(*) CMESSAGE   ! In - Error message from model
*/
*/  There is a dummy variable which should be an array
*/
*DECLARE HYD_INTCT1A
*D AJS1F401.1167
     &  SOILB(LAND),              ! IN Dummy
*/
*/   Not a bounds fix but a small buglet if numbers go negative.
*/
*DECLARE EVP3A
*D GSS1F403.393,394
        if (work1(i).le.0.0) then
           r_work1(i)=0.0
        else
           r_work1(i)=work1(i)**tl1
        end if
        if (work2(i).lt.0.0) then
           r_work2(i)=0.0
        else
           r_work2(i)=work2(i)**P_LQ2
        end if
*D GSS1F403.409,410
        if (work1(i).le.0.0) then
           r_work1(i)=0.0
        else
           r_work1(i)=work1(i)**ti1
        end if
        if (work2(i).lt.0.0) then
           r_work2(i)=0.0
        else
           r_work2(i)=work2(i)**P_ICE2
        end if
*/
*/   If the domain has no land, then the SF_EXCH scheme is called
*/   with the pointer for land points set to zero. This triggers a
*/   bounds error but within the subroutine, I could not see any
*/   access to these arrays if the land points was set to zero.
*/   However, subroutine must be called because exchange with
*/   ocean points also calculated. Hence quick hack
*/
*DECLARE BDYLYR5A
*I BDYLYR5A.698
     +,LANDT
*B BDYLYR5A.902
      LANDT=LAND1
      IF (LAND1.EQ.0) LAND1=1
*B BDYLYR5A.930
      LAND1=LANDT
*/
*/   This is a boundsfix hack for a potentially more serious
*/   problem. Sometimes the initial convective downdraught massflux
*/   is called with the cloud top being level 1. It then subtracts 1
*/   and hence a bounds fix error occurs. I only encountered this error
*/   when attempting to fix a negative pressure error so hope that the
*/   error is only valid when model is crashing anyway.
*/
*DECLARE FLXINI2A
*B FLXINI2A.79
      IF (KDDREF.EQ.0) KDDREF=1
