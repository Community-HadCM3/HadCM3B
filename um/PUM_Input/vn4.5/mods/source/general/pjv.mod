*IDENT PJV_BUGS
*/
*/ These are a set of bug fixes that I encountered when configuring the
*/ model for a radically different climate
*/
*DECLARE ICEUPDT
*D ICEUPDT.281
        IF (dela(i,j).GT.0.0.AND.AICE(I,J).GT.0.0) THEN
*DECLARE SICEHT4A
*D SICEHT4A.80
      else if (ice_fraction(i).le.0.0.or.
     :         di(i).le.0.0.or.
     :         ashtf(i).eq.0.0) then
*DECLARE HEATCP5A
*D HEATCP5A.158
        IF (TSL(I).GE.TMAX(I).OR.B(I).LE.0.0) THEN
*DECLARE SOILHT5A
*D SOILHT5A.323
        IF (TSL(I,N).GT.TMAX(I,N).OR.B(I).LE.0.0) THEN
*D SOILHT5A.367
        IF (TSL(I,N).GE.TMAX(I,N).OR.B(I).LE.0.0) THEN
*D SOILHT5A.419
        IF (TSL(I,N).GT.TMAX(I,N).OR.B(I).LE.0.0) THEN
*D SOILHT5A.463
        IF (TSL(I,N).GE.TMAX(I,N).OR.B(I).LE.0.0) THEN
*DECLARE VERTCOFT
*I VERTCOFT.112
         if (dvel2q(i,k).gt.1.0) dvel2q(i,k)=1.0
*DECLARE SFRIB5A
*I SFRIB5A.266
      do i=1,p_points
         if (z0m(i).gt.1.e30) z0m(i)=1.e-3
         if (z0msea(i).gt.1.e30) z0msea(i)=1.e-3
         if (z0m_eff(i).gt.1.e30) z0m_eff(i)=1.e-3
      end do
*DECLARE STATE
*I ORH1F305.5234
      if (tq(i,k).gt.100.0)  tq(i,k)=100.0
      if (tq(i,k).lt.-10.0)  tq(i,k)=-10.0
      if (sq(i,k).gt.20.0)  sq(i,k)=20.0
      if (sq(i,k).lt.-20.0) sq(i,k)=-20.0
*DECLARE MIXLAY
*D MIXLAY.234
         if (wme(i).gt.0.0) then
            wmxe(i) = wme(i) * (C2DTTS*LAMDA*1000.0)
         else
            wmxe(i) = 0.0
         end if
*I MIXLAY.259
         if (wme(i).gt.0.0) then
            if (drho_net(i).lt.-1.E38) then
               drho_net(i)=-1.E38
            else if (drho_net(i).gt.1.E38) then
               drho_net(i)= 1.E38
            end if
*I MIXLAY.274
         end if
