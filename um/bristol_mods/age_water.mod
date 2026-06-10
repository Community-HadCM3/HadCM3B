*IDENT age.mod
*/
*/ mod to include age as a prognostic tracer
*/----------------------------------------------------------------------
*/
*DECLARE OTRACPNT
*/ Passing AGE_TRACER pointer from STOCNPT to BIOLOGY
*I OTRACPNT.38
     &        AGE_TRACER,
*I OTRACPNT.54
     &        AGE_TRACER,
*/
*/ Initialising the value of AGE_TRACER in STOCNPT
*DECLARE STOCNPT1
*I OJP0F404.721
          IF (IFLD.EQ.16) THEN
            AGE_TRACER = cox_tracer
          ENDIF
*DECLARE TRACER
*I OOM2F405.292
      REAL RDCONV
*B TRACER.1267
      rdconv=1./(86400.0*360.0)
      DO K=1,KM
         DO I=1,IMT
            TA(I,K,AGE_TRACER)=TA(I,K,AGE_TRACER)+
     :           rdconv*TIMESTEP(K)
            IF (K.EQ.1) TA(I,K,AGE_TRACER)=0.0
         END DO
      END DO
