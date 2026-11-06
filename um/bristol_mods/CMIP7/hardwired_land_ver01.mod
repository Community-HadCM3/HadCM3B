*/
*/  Mod that converts perturbed ensemble to
*/  hardwired version
*/
*/Extended to include ALPHA and G_AREA.
*ID ID_LAND_CC
*DECLARE TRIF
*/
*/ Delete variable definitions
*/ F0,LAI_MIN,NL0, alpha,g_area
*/ R_GROW, TLOW and TUPP
*/ Also delete ALPHA and G_AREA
*/
*D TRIF.68
      DATA ALPHA /0.08,0.08,0.08,0.040,0.08/
*D TRIF.76
      DATA F0 /0.875,0.875,0.900,0.800,0.900/
*D TRIF.79
      DATA G_AREA /0.004,0.004,0.10,0.10,0.05/
*D TRIF.86,87
      DATA LAI_MIN /4.0,4.0,1.0,1.0,1.0/
      DATA NL0 /0.050,0.030,0.060,0.030,0.030/
*D TRIF.91
      DATA R_GROW /0.25,0.25,0.25,0.25,0.25/
*D ABX1F405.1738,1739
      DATA TLOW /-0.0,-5.0,0.0,13.0,0.0/
      DATA TUPP /36.0,31.0,36.0,45.0,36.0/
*DECLARE MICROB7A
*D MICROB7A.68
      PARAMETER (KAPS = 0.5E-8, Q10 = 2.0)
*DECLARE PHYSIO7A
*/
*/ Introduce the perturbed volumetric soil moisture
*/ concentration above which stomata are not sensitive
*/ to soil water (m3 H2O/m3 soil).
*/
*D PHYSIO7A.36
     &,                   V_CRIT_NEW,V_SAT,V_WILT,WIND,Z0V,Z1
*D PHYSIO7A.80
     &,V_CRIT_NEW(LAND_FIELD)
*I PHYSIO7A.130
      REAL V_CRIT_ALPHA
*I PHYSIO7A.135
      V_CRIT_ALPHA=0.343
*I PHYSIO7A.142
*/
*/Define the new critical soil moisture concentration
*/
      DO L=1,LAND_FIELD
         V_CRIT_NEW(L) = V_WILT(L) +
     &      V_CRIT_ALPHA * (V_SAT(L) - V_WILT(L))
      ENDDO
*/
*/Remove reference to old V_CRIT and replace with
*/reference to V_CRIT_NEW
*/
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
