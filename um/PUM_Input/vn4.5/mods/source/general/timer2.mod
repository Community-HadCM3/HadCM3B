*ID TIMER
*/
*/ Declare external function "SECOND" in decks TIMER1A and TIMER3A
*/ in a way which matches the function declaration in TIMEFN2A
*/
*DECLARE TIMER1A
*D GIE1F304.55
*IF DEF,SUN,OR,DEF,LINUX
      REAL*8 SECOND
*ELSE
      REAL SECOND
*ENDIF
*DECLARE TIMER3A
*D TIMER3A.1234
*IF DEF,SUN,OR,DEF,LINUX
      REAL*8 SECOND
*ELSE
      REAL SECOND
*ENDIF
*/
*/ and fix up call to SECOND() -- shouldn't have an argument
*/
*DECLARE TIMEFN2A
*D PXTIMEFN.19
      ELPTIME=SECOND()+ OFFSET
