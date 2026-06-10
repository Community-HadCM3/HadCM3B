*/
*/ Replace debugview call with dbx call on non CRAY machines
*/
*DECLARE qsmain
*D GEX4U402.155
*IF DEF,CRAYPVP,OR,DEF,CRAYMPP,OR,DEF,METOCRAY
  debugview $LOADMODULE core
*ELSE
  echo where | dbx $LOADMODULE core
*ENDIF

