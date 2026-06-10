*ID SM_STREAM
*DECLARE RELAX
*I RH011293.209
      REAL PS(IMT_STREAM,0:JMT_STREAM+1),PBS(IMT_STREAM,0:JMT_STREAM+1)
      REAL P4
*I RELAX.687
C
      p4=0.01*DTSF/7200.0
C
      DO J=J_1,J_JMT
         DO I=2,IMT-1
            PBS(i,j)=PB(i,j) +
     :       p4*0.25*(PB(i-1,j)+PB(i+1,j)-2.0*PB(i,j))
            PS(i,j)=P(i,j) +
     :       p4*0.25*(P(i-1,j)+P(i+1,j)-2.0*P(i,j))
         end do
      end do
C
      DO J=J_1,J_JMT
         DO I=2,IMT-1
            if (ismask(i,j).eq.0) then
               PB(i,j)=PBS(i,j)
               P(i,j)=PS(i,j)
            end if
         end do
      end do
      IF (L_OCYCLIC) THEN
         DO J=J_1,J_JMT
            PB(1,J)=PB(IMUM1,J)
            PB(IMU,J)=PB(2,J)
            P(1,J)=P(IMUM1,J)
            P(IMU,J)=P(2,J)
         ENDDO
      ENDIF
