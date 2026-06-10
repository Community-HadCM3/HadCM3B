*ID PXCONFIG
*/
*/ Adds the default submission method to minimise hand-edits
*/
*DECLARE configure_execs
*D GSH5U404.123,GSH5U404.124
  # Default submission method...hand-edit if necessary
  $OUTDIR/$exec.script
*/
*DECLARE configure_all_sects
*D GSH5U404.269,GSH5U404.270
  # Default submission method...hand-edit if necessary
  $OUTDIR/$sect.script
*/
*/ Gives some written information when builds have failed
*/
*DECLARE configure_execs
*I configure_execs.63
*IF -DEF,METOCRAY
  echo "$exec: completed with errors"
*ENDIF
*I configure_execs.73
*IF -DEF,METOCRAY
  echo "$exec: completed with errors"
*ENDIF
*/
*DECLARE configure_all_sects
*I configure_all_sects.47
*IF -DEF,METOCRAY
  echo "$sect: completed with errors"
*ENDIF
*I GSH5U404.252
*IF -DEF,METOCRAY
    echo "$sect: completed with errors"
*ENDIF
