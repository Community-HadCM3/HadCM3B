*ID TIMERMOD
*/
*DECLARE TIMER1A
*I GIE1F304.56
      integer*4 lunit
      external flush
      write(6,*) sub,' ',i
      lunit=6
      call flush(lunit)
