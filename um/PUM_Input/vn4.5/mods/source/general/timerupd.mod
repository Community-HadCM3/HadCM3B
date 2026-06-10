*ID TIMUPD
*/
*/ TIMEF is an SGI intrinsic function and a UM subroutine name so to avoid
*/ confusion remove all calls to TIMEF, replace with call to TIMEFN.
*/ TIMEFN is the same as TIMEF subroutine with machine specific
*/ calls removed and replaced with f90 intrinsic function date_and_time.
*/
*DECLARE TIMER1A
*D PXTIMEFN.26,PXTIMEFN.28
*D PXTIMEFN.29,PXTIMEFN.32
      CALL TIMEFN(ELPSTART)
*D PXTIMEFN.33,PXTIMEFN.36
      CALL TIMEFN(ELPEND)
*D PXTIMEFN.37,PXTIMEFN.40
         CALL TIMEFN(ELPEND)
*D PXTIMEFN.41,PXTIMEFN.44
      CALL TIMEFN(ELPSTART)
*D PXTIMEFN.45,PXTIMEFN.48
      CALL TIMEFN(ELPEND)
*D PXTIMEFN.49,PXTIMEFN.52
      CALL TIMEFN(ELPSTART)
*/
*DECLARE TIMER3A
*D PXTIMEFN.53,PXTIMEFN.59
      CALL TIMEFN(temp)
*/
*DECLARE TIMEFN2A
*D PXTIMEFN.14
*D TIMEFN2A.40
      SUBROUTINE TIMEFN(elptime)
*D TIMEFN2A.45,TIMEFN2A.48
!   TIMEFN calls the f90 function date_and_time which returns the number
!   of hours minutes seconds and micro seconds in a day.
*D ANF0F400.2,APB4F402.18

      integer date_time(8)

      call date_and_time(values=date_time)

      ELPTIME=(date_time(5)*60.0+date_time(6))*60.0+
     :         date_time(7)+(date_time(8)/1000.0) + OFFSET

*D PXTIMEFN.25
