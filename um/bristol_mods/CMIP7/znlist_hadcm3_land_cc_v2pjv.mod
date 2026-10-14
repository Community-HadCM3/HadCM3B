*/=============================================
*/Mod to enable a perturbed physics ensemble
*/of terrestrial carbon cycle parameters to
*/be performed. It is based on mods from
*/Ben Booth but has been adapted to take
*/account of the necessary different coding
*/standard needed for FAMOUS (UM version 4.5.3)
*/versus HadCM3 (Um version 4.7). Comments
*/within this mod refer to the line below the
*/comment.
*/
*/Jonny Williams, April 2011
*/
*/
*/Extended to include ALPHA and G_AREA.
*/
*/Sebastian Steinig, September 2024
*/
*/=============================================
*/
*ID ID_LAND_CC
*/
*DECLARE TRIF
*/
*/ Delete variable definitions
*/ F0,LAI_MIN,NL0, alpha,g_area
*/ R_GROW, TLOW and TUPP
*/ Also delete ALPHA and G_AREA
*/
*D TRIF.10,12
     + A_WL(NPFT)       ! Allometric coeff relating
*D TRIF.30
*D ABX1F405.1726
*D TRIF.43,45
*D TRIF.54
*D TRIF.59
*D TRIF.60,62
*D TRIF.68
*D TRIF.76
*D TRIF.79
*D TRIF.86,87
*D TRIF.91
*D ABX1F405.1738
*D ABX1F405.1739
*/
*/Define the common deck of variables to be perturbed.
*COMDECK C_LAND_CC
      REAL ALPHA(NPFT),F0(NPFT),G_AREA(NPFT),LAI_MIN(NPFT),
     +NL0(NPFT),R_GROW(NPFT),TLOW(NPFT),TUPP(NPFT),Q10,
     +V_CRIT_ALPHA,KAPS
C
      COMMON /COMMON_LAND_CC/ ALPHA,F0,G_AREA,LAI_MIN,NL0,
     +R_GROW,TLOW,TUPP,Q10,V_CRIT_ALPHA,KAPS
*/
*/Globally recall the variables which were deleted
*/from the TRIF deck
*I TRIF.63
*CALL C_LAND_CC
C
*/
*DECLARE MICROB7A
*I MICROB7A.56
*/NSTYPES defines the number of Plant Functional Types (PFTs)
*/as well as various other surface-specific quantities
*CALL NSTYPES
C
*/This calls the previously defined common block
*CALL C_LAND_CC
C
*/The following 6 lines Remove Q10 and KAPS
*/from the microbiology deck. In Ben Booth's original mod
*/it is only Q10 which is deleted in this way. I can't
*/work out why this is but this solution is necessary
*/due to the inclusion of the definition of KAPS
*/within the common deck
*D MICROB7A.63
*D MICROB7A.64
*D MICROB7A.65
*D MICROB7A.66
*D MICROB7A.67
*D MICROB7A.68
*/
*/Reads in control information from NAMELIST, and
*/copies into dump header/history file for reference.
*DECLARE READLSA1
*I READLSA1.88
C
*CALL NSTYPES
C
*CALL C_LAND_CC
C
      NAMELIST /LAND_CC/ ALPHA,F0,G_AREA,LAI_MIN,NL0,
     +R_GROW,TLOW,TUPP,Q10,V_CRIT_ALPHA,KAPS
C
*/
*B READLSA1.132
      WRITE(6,*) 'Print variables from namelists'
      REWIND 5
      READ(5,LAND_CC)
      REWIND 5
      WRITE(6,16) 'ALPHA:    ',ALPHA(1),ALPHA(2),ALPHA(3)
     +                        ,ALPHA(4),ALPHA(5)
      WRITE(6,16) 'F0:       ',F0(1),F0(3),F0(3),F0(4),F0(5)
      WRITE(6,16) 'G_AREA:   ',G_AREA(1),G_AREA(2),G_AREA(3)
     +                        ,G_AREA(4),G_AREA(5)
      WRITE(6,16) 'LAI_MIN:  ',LAI_MIN(1),LAI_MIN(2),LAI_MIN(3)
     +                        ,LAI_MIN(4),LAI_MIN(5)
      WRITE(6,16) 'NL0:      ',NL0(1),NL0(2),NL0(3),NL0(4),NL0(5)
      WRITE(6,16) 'R_GROW:   ',R_GROW(1),R_GROW(2),R_GROW(3)
     +                        ,R_GROW(4),R_GROW(5)
      WRITE(6,16) 'TLOW:     ',TLOW(1),TLOW(2),TLOW(3)
     +                        ,TLOW(4),TLOW(5)
      WRITE(6,16) 'TUPP:     ',TUPP(1),TUPP(2),TUPP(3)
     +                        ,TUPP(4),TUPP(5)
      WRITE(6,22) 'Q10:      ',Q10
      WRITE(6,22) 'V_CRIT_ALPHA:   ',V_CRIT_ALPHA
C
16    format(A13,5F9.3)
21    format(A13,e12.4)
22    format(A20,F5.3)
C
*/
*/Introduce V_CRIT_ALPHA, V_CRIT_NEW into the plant physiology deck
*DECLARE PHYSIO7A
*/Introduce the perturbed volumetric soil moisture
*/concentration above which stomata are not sensitive
*/to soil water (m3 H2O/m3 soil).
*/
*D PHYSIO7A.36
     &,                   V_CRIT_NEW,V_SAT,V_WILT,WIND,Z0V,Z1
*D PHYSIO7A.80
*B PHYSIO7A.81
     &,V_CRIT_NEW(LAND_FIELD)
*I PHYSIO7A.135
*CALL C_LAND_CC
*I PHYSIO7A.142
*/
*/Define the new critical soil moisture concentration
      DO L=1,LAND_FIELD
         V_CRIT_NEW(L) = V_WILT(L) +
     &      V_CRIT_ALPHA * (V_SAT(L) - V_WILT(L))
      ENDDO
*/Remove reference to old V_CRIT and replace with
*/reference to V_CRIT_NEW
*D PHYSIO7A.198
     &,   F_ROOT,FRAC(1,N),STHU,V_CRIT_NEW,V_SAT,V_WILT
*D PHYSIO7A.226
     &,   F_ROOT,FRAC(1,N),STHU,V_CRIT_NEW,V_SAT,V_WILT
*/
*/Change calls to V_CRIT to V_CRIT_NEW in SMC_EXT
*/subroutine for completeness
*/
*DECLARE SMCEXT7A
*/
*D SMCEXT7A.24
     &,                   F_ROOT,FRAC,STHU,V_CRIT_NEW,V_SAT,V_WILT
*/
*D SMCEXT7A.71
*B SMCEXT7A.72
     &,V_CRIT_NEW(NPNTS)
*/
*D SMCEXT7A.120
*B SMCEXT7A.121
     &               /(V_CRIT_NEW(I)-V_WILT(I))
