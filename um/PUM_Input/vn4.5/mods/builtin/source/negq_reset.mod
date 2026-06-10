*ID PXNEGQ
*/ Negative q in the boundary conditions file of a LAM
*/ can lead to the UM aborting many timesteps into a
*/ run. This mod just resets it to zero.
*C BOUNDVA1
*DECLARE BOUNDVA1
*I APB4F401.46
        do i=jtheta(level),jtheta(level)+p_field-1
          if (d1(i) .lt. 0.0) then
            write(6,*)'Theta at level ',level,' point ',i,d1(i)
            d1(i)=0.0
          endif
        enddo
*I APB4F401.52
        do i=jq(level),jq(level)+p_field-1
          if (d1(i) .lt. 0.0) then
            write(6,*)'Q at level ',level,' point ',i,d1(i)
            d1(i)=0.0
          endif
        enddo
