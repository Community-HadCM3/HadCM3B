*ID PXMKEXEC
*/
*/ Allows for longer alldefs lines
*/
*DECLARE mkexecxref
*I mkexecxref.129
OLDIFS=$IFS
*D mkexecxref.132,GAV1U405.128
  IFS=$OLDIFS
  for defsm in \
    `$UM_AWK "/$section .*DEFS .*@host@/"'{for (i=4; i<=NF; i++)
     print $i }' $XREFMID`
  do
*D mkexecxref.138
*D mkexecxref.169,mkexecxref.172

    chardefs=`echo $alldefs | $UM_AWK '{print length}'`
    tab1=1
    tab2=15
    tab3=`expr 32 + $chardefs + 4 + 14`
    tab4=`expr $tab3 + 15`

    echo \
"s/$section\t.*DEFS .*@host@ .*${alldefs}.*$/\
$section\tDEFS  $BUILDHOST\t$usedefs/"\
 | expand -t"$tab1,$tab2,$tab3,$tab4" >> $SEDSCRIPT
*I mkexecxref.179
  done
