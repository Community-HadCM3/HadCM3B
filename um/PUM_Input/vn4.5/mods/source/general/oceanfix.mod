*ID OCEANFIX
*DECLARE ROWCALC
*I ROWCALC.565
      ! If this PE owns the POLAR row(s) then set values to
      ! proper RMDIs on the 1st timestep. Use TA, UA and VA
      ! to temporarily hold slabs of RMDI values. Only bother
      ! with this on the 1st timestep.
      IF (JFIN.EQ.JMT_GLOBAL.AND.ITT.EQ.1) THEN

         ! Set TA slab to RMDI
         DO N=1,NT
            DO K=1,KM
               DO I=1,IMT
                  TA(I,K,N)=RMDI
               ENDDO ! over I
            ENDDO  ! over K
         ENDDO  ! over N

         ! Set velocities to RMDI
         DO K=1,KM
            DO I=1,IMT
               UA(I,K)=RMDI
               VA(I,K)=RMDI
            ENDDO ! over I
         ENDDO  ! over K

         ! Write these RMDI values into the most northerly row
         CALL UMWRITE(
*CALL ARGSIZE
*CALL ARGD1
*CALL ARGDUMO
*CALL ARGPTRO
     &    LABS(NDISKA),J_JMT,TA
     &,   NDISKB,NDISK,NDISKA,FKMP,FKMQ )
      ENDIF
