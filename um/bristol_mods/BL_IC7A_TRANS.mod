*DECLARE BL_IC7A
*/*I BL_IC7A.452
*/     &,ETRAN(P_FIELD) ! OUT total evapotranspiration
*/*D BL_IC7A.518
*B BL_IC7A.780
!-----------------------------------------------------------------------
! Calculate TRANSPIRATION RATE
!-----------------------------------------------------------------------
      DO I=1,P_FIELD
        ETRAN(I)=0.
      ENDDO

      DO L=1,LAND_FIELD
        DO N=1,SM_LEVELS
        ETRAN(LAND_INDEX(L))=ETRAN(LAND_INDEX(L)) + EXT(L,N)
        ENDDO
      ENDDO
