*ID BL7AFIX
*//
*//--------------
*DECLARE BDYLYR7A
*//--------------
*I BDYLYR7A.1231
!-----------------------------------------------------------------------
! 10 Set RHOKH, the coefficients required for tracer mixing.
!    Required 5B and after due to change in contents of RHOKH in rest
!    of routine.
!-----------------------------------------------------------------------

      DO K = 2,BL_LEVELS
        DO I=P1,P1+P_POINTS-1
          RHOKH(I,K) = GAMMA(K)*RHOKH(I,K)*RDZ(I,K)
        ENDDO
      ENDDO
