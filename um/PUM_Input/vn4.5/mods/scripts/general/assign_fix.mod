*ID ASSIGNFX
*/
*/  If running with auto archiving on, then "assign -f 77 g:sf" will always
*/  be done. This is mean't for running OASIS but will cause run to fail
*/  on SGI (and probably other machines). Only do above assign if OASIS
*/  is running, this is the master model and you are running on a CRAY MPP
*/  machine. May need to change this if OASIS is ever ported to run on a
*/  machine other than a T3E.
*/
*DECLARE qsmain
*I GPB0U304.19
*IF DEF,CRAYMPP
  if [ $OASIS = 'true' -a $OMASTER = 'true' ]
  then
*I CJC1U404.90
  fi
*D GEX4U402.141
*I GLW1U404.247
  if [ $OASIS = 'true' -a $OMASTER = 'true' ]
  then
*I CJC1U404.99
  fi
