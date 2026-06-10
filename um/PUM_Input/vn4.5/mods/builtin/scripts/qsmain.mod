*ID PXQSMAIN
*/
*/ Assigns environment variable (ARG1) to value of $1
*/
*DECLARE qsmain
*I GLW3U404.37
#L     ARG1      - Argument passed in as $1
*I qsmain.230
ARG1=$1
*D GNF2U400.4
CCODEA=cc${ARG1}c
*D GEX4U402.57
      echo "$0: Model $ARG1 - Error(s) in update step"
*D GEX4U402.84
        echo "$0: Model $ARG1 - Error(s) in C code update step"
*D GKR1U405.70
`echo *DEFINE $PROGDEFS | $UM_SED -e 's/,MPP,/,/' -e 's/^MPP,//' \
                              -e 's/,MPP$//' -e 's/^MPP$//'`
*D qsmain.396
  echo "$ARG1: Successfully built load module -- no run requested"
*D qsmain.399
  echo "$ARG1: Starting run"
*D qsmain.752,GKR0U304.3
  echo "$ARG1: Run failed"
  echo "$ARG1: Information on which CPU was in use follows:-"
*D qsmain.754
  echo "$ARG1: debug information (if activated) follows :-"
*D qsmain.770
      echo "$ARG1: $RMSERVER"
*D qsmain.775
      echo "$ARG1: Run terminated normally"
*D qsmain.779
    echo "$ARG1: Run terminated normally"
*/
*/ Changes /dev/null filename for LINUX due to error closing it
*/
*D qsmain.674
*IF DEF,LINUX
  UNIT08=$PIPE
*ELSE
  UNIT08=/dev/null
*ENDIF
*/
*/ Adds DEF SGI and associated code
*/
*I GEX4U402.142
*ELSEIF DEF,SGI,AND,DEF,MPP
  mpirun -np $UM_NPES $LOADMODULE >>$OUTPUT
*I GEX4U402.147
*ELSEIF DEF,SGI,AND,DEF,MPP
  mpirun -np $UM_NPES $LOADMODULE >>$OUTPUT
*/
*/ Change CRAYMPP to MPP
*/
*D GKR3U405.11
*IF DEF,MPP
