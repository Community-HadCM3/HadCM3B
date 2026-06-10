*ID PXZONMAT
*/
*/ Remove double comma from format statement
*/
*DECLARE ZONMAT1A
*D ZONMAT1A.1379
333   FORMAT(T2,I3,1X,2(2(F6.1,1X),1X),1X,2(F7.2,2X),1X,F7.4)
*D ZONMAT1A.1402
     &  T72,2(2(F6.1,1X),1X),1X,2(F7.2,2X),1X,F7.4)
