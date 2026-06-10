*ID UGAMPARCH
*/
*DECLARE qsmain
*/
*I qsmain.672

# set up job destination
  YEAR_DAY=`date +%y%j`
  TIME=`date +%H%M%S`
  OUTPUT_SUBID=d$YEAR_DAY.t$TIME
  ARCH_OUTPUT=$MY_OUTPUT/$LSB_JOBNAME.$RUNID.$OUTPUT_SUBID.arch
  bsub -J ${LSB_JOBNAME}_a -W 120 -o $ARCH_OUTPUT \
       < $UMDIR/vn4.5/scripts/archive_altix
*/
*DECLARE qsserver
*/
*D GLW1U401.763
  SUMBYTES_PP=${SUMBYTES_PP:-0}
  SUMBYTES_MPP=${SUMBYTES_MPP:-0}
  SUMBYTES_PMP=${SUMBYTES_PMP:-0}
  SUMBYTES_DMP=${SUMBYTES_DMP:-0}
  SUMBYTES_BF=${SUMBYTES_BF:-0}
  SUMBYTES_DB=${SUMBYTES_DB:-0}
  SUMBYTES_MIX=${SUMBYTES_MIX:-0}
*D GLW1U401.937,GLW1U401.938

# When size of files in a stream are greater than MAXBYTES trigger file
# is copied to DEST_SYS_DIR, and the archive post processing job will tar
# them up and copy them to /hold.

#    MAXBYTES=100000000
    MAXBYTES=300000000
*D GIE2U405.38
              MNFIELDS_TYPE=`echo "$CURRENT_RQST_NAME" | cut -c9`
*DECLARE qscasedisp
*/
*/ Calculate size of files in trigger file using packed data size
*/ Use separate counters for each stream
*/
*D GLW1U401.633,GLW1U401.635
*I GLW1U401.648
              eval NUMBYTES_$CURRENT_RQST_TYPE_TF=`ls -l $MODEL_FILE | \
                                                   $UM_AWK '{print $5}'`
              ((SUMBYTES_$CURRENT_RQST_TYPE_TF = \
                SUMBYTES_$CURRENT_RQST_TYPE_TF + \
                NUMBYTES_$CURRENT_RQST_TYPE_TF ))
*D GIE2U405.60,GIE2U405.61
              if eval test $"SUMBYTES_$CURRENT_RQST_TYPE_TF" -gt $MAXBYTES
*D GLW1U401.656
                eval SUMBYTES_$CURRENT_RQST_TYPE_TF=0
*/
*DECLARE copy2dest
*/
*/ Remove unused space from pp file by running umpack
*/
*D GLW1U401.366
              # Run umpack on pp files
              MODEL_FILE=$TMPDIR/packedpp.$$
              rm -f $MODEL_FILE
              umpack $DATAM/$CURRENT_RQST_NAME $MODEL_FILE
*/
*D GLW1U401.390
  DEST_SYS_DIR=$DUMP2HOLD/$RUNID
  [ ! -d $DEST_SYS_DIR ] && mkdir -p $DEST_SYS_DIR
*D GIE2U405.88
        if test $ARCHTAPE = 'true' -a $UMMACHINE = 'METOCRAY' \
                                   -a $IBM_ARCHNAME != 'OTHER'
*/
*DECLARE autopp_tidyup
*/
*D GLW1U401.297
          DEST_SYS_DIR=$DUMP2HOLD/$RUNID
          [ ! -d $DEST_SYS_DIR ] && mkdir -p $DEST_SYS_DIR
*I GLW1U403.38
        if test $UMMACHINE = 'METOCRAY' -a $IBM_ARCHNAME != 'OTHER'
        then
*I GLW1U401.305
        fi
*/
*DECLARE archfail
*/
*I GIE2U405.70
typeset -l JOBTF
*D GIE2U405.71
  JOBTF=`echo "$file" | cut -c12`
