*ID LUX32
*DECLARE SWCLOP2B
*D SWCLOP2B.91
      PARAMETER ( SWCTOL = 1.E-44 )
*DECLARE CONVEC3A
*D GRB1F405.83
      PARAMETER (SAFETY_MARGIN = 1.0E-44 )
*DECLARE CONVEC3C
*D CONVEC3C.764
      PARAMETER (SAFETY_MARGIN = 1.0E-44 )
*D GRB1F405.83
      PARAMETER (SAFETY_MARGIN = 1.0E-44 )
*ID DAS231299
*/
*/ Based on Warwick Norton's mod for UM vn4.0 in 32 bit.
*/ Includes additional mod to inancila
*/
*DECLARE PRMCH3A
*D PRMCH3A.22,23
     &     TOL_MACHINE=5.96E-8
     &   , SQRT_TOL_MACHINE=2.44E-4
*DECLARE TRSFC3A
*D TRSFC3A.132
            if (TAU(L, I)*SEC_0(L).lt.73.0)then
               TRANS_0(L, I)=EXP(-TAU(L, I)*SEC_0(L))
            else
               TRANS_0(L, I)=0.0
            endif
C
*DECLARE INANCA1A
*D INANCA1A.181
C This calculation has been relaxed for 32-bit machines
      LNER(P1,P2) = ((ABS(P1-P2)) .GT. (1.E-3*ABS(P1+P2)))
*I APB4F401.613
      WRITE (0,*) 'LOOKUPS+FIXHD(152,I) is ', LOOKUPS+FIXHD(152,I)
      WRITE (0,*) 'NLOOKUPS is ', NLOOKUPS
