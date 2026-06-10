*ID PXTIMER1
*/
*/ Change required for DecAlpha, as SUB is read-only and is being
*/ written to. Change I to ICALL for same reason.
*/
*DECLARE TIMER1A
*D GIE1F304.135
           SWORK=SUBNAME(K)
*D GIE1F304.150
     &       K,SWORK,TOTLAP,P,NENTER(K),AT,TOTELAP,PCENT,AVELAP,
     &       SPEEDUP
*/
*I GIE1F304.48
       INTEGER ICALL
*D GPB8F405.22,GIE1F304.57
       IF (I .GT. 100) THEN
         ICALL=I-100
       ELSE
         ICALL=I
       ENDIF
       IF (ICALL.EQ.1) THEN
*D GIE1F304.76
       ELSEIF ((ICALL.EQ.2).AND.(ISTOP.EQ.0)) THEN
*D GIE1F304.159
       ELSEIF ((ICALL.EQ.3).AND.(ISTOP.EQ.0)) THEN
*D GIE1F304.191
       ELSEIF ((ICALL.EQ.4).AND.(ISTOP.EQ.0)) THEN
*D GPB1F401.4
       ELSEIF ((ICALL.LT.1).OR.(ICALL.GT.6)) THEN
*D GPB1F401.6
!      If ICALL<1 or ICALL>6 then there is an error.
!      If 4<ICALL<=6 then this call
