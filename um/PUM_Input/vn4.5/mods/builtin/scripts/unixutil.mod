*ID PXUTILTY
*/
*/ Changes all occurances of awk, sed and grep to
*/ $AWK, $SED and $GREP
*/
*//------------------
*DECLARE allcompfiles
*//------------------
*D GLW2U404.49
sort -f $TEMP/$$tempfile1 | $UM_GREP -E -v '^#| *^$' > $TEMP/$$tempfile2
*D gsh5u403.71
TAGS=`$UM_AWK '/^@/{print $2}' $COMPVARS | $UM_SED 's/=.*//g' |\
*D allcompfiles.124
  VARNAME=`echo $OTHERVARS | $UM_AWK -F= '{print $1}'`
*D GIE3U405.6
        if [[ `echo $DODGYDECKS | $UM_GREP $DECKID` = "" ]]
*D GIE3U405.10
      if [[ `echo $DODGYVARS | $UM_GREP $VARNAME` = "" ]]
*D allcompfiles.162
      VARNAME=`echo $OTHERVARS | $UM_AWK -F= '{print $1}'`
*D gsh5u403.107,gsh5u403.108
      COMPGREP=`$UM_GREP -e "^$DECKID" $TEMP/$$tempfile2 |   \
		$UM_GREP -e "$VARNAME" ` > $TEMP/$$tempfile6
*D gsh5u403.124
    VARNAME=`echo $OTHERVARS | $UM_AWK -F= '{print $1}'`
*D gsh5u403.125,gsh5u403.126
    $UM_GREP -e "$DECKID" $TEMP/compile_vars.sort | \
    $UM_GREP -e "$VARNAME" > $TEMP/$$tempfile8
*//--------------
*DECLARE archfail
*//--------------
*D GLW1U401.60
      LINECOUNT=`wc -l $file | $UM_AWK '{print $1}'`
*//-------------------
*DECLARE autopp_tidyup
*//-------------------
*D GLW1U401.151
    last_request=`$UM_GREP %%% "$RUNID.requests" | tail -n -1`
*D GLW1U401.153
    req_type=`echo "$last_request" |$UM_AWK '{print $3}'`
*D GLW1U401.157
      last_file=`echo "$last_request" | $UM_AWK '{print $2}'`
*D GLW3U403.12
        intrigger=`$UM_GREP $last_file "$TFPREFIX.$runid_up*"`
*D GLW3U403.13
                 2) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP X00`
*D GLW3U403.14
               1|4) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP D00`
*D GLW3U403.15
               3|5) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP C00`
*D GLW3U403.16
                 2) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP X00`
*D GLW3U403.17
               1|3) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP P00`
*D GLW3U403.18
               4|5) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP C00`
*D GLW3U403.19
                 2) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP X00`
*D GLW3U403.20
               1|3) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP M00`
*D GLW3U403.21
               4|5) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP C00`
*D GLW3U403.22
                 2) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP X00`
*D GLW3U403.23
               1|4) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP B00`
*D GLW3U403.24
               3|5) TRIGGER_FILE=`ls "$TFPREFIX.$runid_up*" | \
                                 $UM_GREP C00`
*D GLW1U401.279
TRIGGER_FILES=`ls|$UM_GREP $TFPREFIX`         # List trigger files
*D GLW1U401.289
          LINECOUNT=`wc -l $file | $UM_AWK '{print $1}'`
*//-------------
*DECLARE camelot
*//-------------
*D gex5u403.16
    $UM_AWK -vok="no" \
*D gex5u403.22
RES=`$UM_GREP  -i "Fatal Error: All headers contain -99" $CAM_LOG | \
    wc -l`
*//----------------
*DECLARE camjobinfo
*//----------------
*D GEHOU401.1,GEHOU401.2
$UM_SED 's/\^/|/g;s/ *$//' $PPXREFU.PRESM_* | \
  $UM_GREP -v "RECORDS in this file" >>$jifile
*//----------------
*DECLARE checkcdeck
*//----------------
*D GSHBU404.8
  for deck in `cat $CDECKS | $UM_GREP -E '\*C' | $UM_AWK '{print $2}' |\
*//--------------
*DECLARE checkdbd
*//--------------
*D GSHBU404.31
  `$UM_GREP DEF_SWITCHES $OBJXREF | $UM_SED 's/DEF_SWITCHES *//g'`
*D GSHBU404.38,GSHBU404.39
for id in `$UM_GREP -E "$SECTION DEFS" $OBJXREF |\
  $UM_SED -e "s/$SECTION DEFSM//g" -e "s/$SECTION DEFS//g" \
*D GSHBU404.41
  $UM_GREP -E -v '^X|^OR' | sort -u`
*D checkdbd.220
$UM_SED 's/+//g' tmp_sectdefs | sort | uniq > sectdefs
*D GKR4U405.2,checkdbd.227
for deck in `cat $OBJXREF | $UM_GREP -E "$SECTION DECK" |\
	$UM_AWK '{print $3}' | tr -s "," "\012" `
*D GRO1U405.27
      if $UM_GREP $rshdef notordefs > grepfile
*D GRO1U405.31
         if $UM_GREP -E "$rshdef" allordefs > grepfile
*D GRO1U405.45,GRO1U405.48
   for rshdef in `head -n 1 $DPATH/$deck.dk | $UM_GREP -E '^\*IF ' |\
            $UM_AWK '{print $2}' |\
            $UM_GREP -E \
            '^DEF,[A-Z][0-9][0-9]_[0-9][A-Z](,.*'AND',.*)?$' |\
            tr -s "," "\012" | $UM_GREP -E -v '^DEF|^OR|^AND|^\-DEF'`
*D GRO1U405.50
      if $UM_GREP -E "$rshdef" notordefs > grepfile
*D GRO1U405.55
         if $UM_GREP "$rshdef" allordefs > grepfile
*D GRO1U405.57
            $UM_GREP -E -v "$rshdef" allordefs > allordefs
*D checkdbd.265
   	    for def in `cat tmp_deckdefs | $UM_GREP -E -v "$sectid" |\
*//------------------
*DECLARE checkdbdexec
*//------------------
*D GSHBU404.19,checkdbdexec.159
$UM_GREP -E "$SECTION" $FILE | \
  $UM_GREP -E "DEFS .*ALL|DEFS .*$BUILDHOST" |\
  $UM_AWK '{print $4}' | tr -s "," "\012" |\
*D checkdbdexec.168,checkdbdexec.169
for deck in `cat $FILE | $UM_GREP -E "$SECTION" |\
	$UM_GREP -E -e 'DECKS ALL' -e 'DECKC ALL' |\
        $UM_AWK '{print$4}' |\
*D checkdbdexec.209
   	    for def in `cat tmp_deckdefs | $UM_GREP -E -v "$sectid" |\
            sort -u`
*//---------------
*DECLARE checkexec
*//---------------
*D GSHBU404.54,GSHBU404.55
for section in `$UM_GREP -E 'TITLE' $EXECXREF | $UM_GREP -E -v '^#' |\
		$UM_AWK '{print $1}' | sort -u `
*D GSHBU404.56,GSHBU404.57
   $UM_GREP -E "$section" $EXECXREF |\
     $UM_GREP -E "DEFS .*ALL|DEFS .*$BUILDHOST" |\
     $UM_AWK '{print $4}' | tr -s "," "\012" | sort -u > sectdefs
*D GSHBU404.58,checkexec.132
   for deck in `$UM_GREP -E "$section" $EXECXREF |\
	$UM_GREP -E -e 'DECKS ALL' -e 'DECKC ALL' |\
        $UM_AWK '{print$4}' |\
*D GSHBU404.63
   $UM_GREP -E -v '^ *$' tmp_deckdefs | sort -u > deckdefs
*//--------------
*DECLARE checkobj
*//--------------
*D GSHBU404.80
  `$UM_GREP DEF_SWITCHES $OBJXREF | $UM_SED 's/DEF_SWITCHES *//g'`
*D GSHBU404.87,GSHBU404.88
for section in `$UM_GREP -E 'TITLE' $OBJXREF | $UM_GREP -E -v '^#'|\
	$UM_AWK '{print $1}' | sort -u`
*D GSHBU404.90,GSHBU404.91
   for id in `$UM_GREP -E -e "$section DEFS" $OBJXREF |\
      $UM_SED -e "s/$section DEFSM//g" -e "s/$section DEFS//g" \
*D GSHBU404.93
       $UM_GREP -E -v '^X|^OR' | sort -u`
*D GSHBU404.94,checkobj.252
   for deck in `$UM_GREP -E "$section DECK" $OBJXREF |\
	 $UM_AWK '{print $3}' | tr -s "," "\012" `
*D GSHBU404.98,checkobj.274
   $UM_GREP -E -v '^ *$' tmp_deckdefs | sort -u |\
   $UM_GREP -E -v "$sectid" > deckdefs
*D GSHBU404.99
   $UM_SED 's/+//g' tmp_sectdefs | sort -u > sectdefs
*D checkobj.287
   	    cat tmp_deckdefs |$UM_GREP -E -v '^ *$'|\
            $UM_GREP -E -v "$sectid" |\
*//-------------------------
*DECLARE configure_all_sects
*//-------------------------
*D GSH5U404.222
   $UM_GREP -E -v \
*D GSH5U404.224
   $UM_AWK '{print $1}'|\
*//---------------------
*DECLARE configure_execs
*//---------------------
*D configure_execs.38,GAV1U405.154
for exec in `cat $EXECXREF| $UM_AWK '{print $1}'|\
               $UM_GREP -E -v '#' | $UM_GREP -E -v 'MACHINE' |\
               sort -u | flower`
*//---------------
*DECLARE copy2dest
*//---------------
*D GLW1U401.396
   LINECOUNT=`wc -l $MODEL_FILE | $UM_AWK '{print $1}'`
*//----------------
*DECLARE expandpath
*//----------------
*D expandpath.66
  echo $out | $UM_SED 's/\/\.$//g'
*//-------------
*DECLARE findstr
*//-------------
*D findstr.68
    echo $string| $UM_GREP -x $fstring  > /dev/null
*//------------
*DECLARE flower
*//------------
*D flower.55
  $UM_AWK '{print tolower($0)}'
*//---------------
*DECLARE fnlistopt
*//---------------
*D fnlistopt.94,fnlistopt.95
      icommand=`$UM_GREP "@define.*$type\_CMD"  $file| cut -d= -f2-`
      icomopts=`$UM_GREP "$istr.*$type\_OPTS" $file| cut -d= -f2-`
*D fnlistopt.103
# $UM_GREP FCOM_CMD $UCOMPVARS -> FCOM_CMD=f90 | cut -d= -f2-
*D fnlistopt.105
# $UM_GREP FCOM_OPTS $UCOMPVARS -> FCOM_OPTS= | cut -d= -f2-
*D fnlistopt.113
      test=`$UM_GREP -E -i "^\+$deck|$deck" $file`
*D fnlistopt.125,fnlistopt.126
      xcomopts=`$UM_GREP -E -v "$type\_CMD|$type\_OPTS" $file|\
        $UM_GREP -E "^$istr.*$type\_|^\+$istr.*$type\_" | cut -d= -f2-`
*D fnlistopt.132,fnlistopt.133
# $UM_GREP -E -v "FCOM_CMD|FCOM_OPTS" $file -> ignores lines in the
# file which contain these elements | $UM_GREP -E "^@fort.*$FCOM" ->
*D fnlistopt.144,fnlistopt.145
      command=`$UM_GREP -i "$deck $type\_CMD" $file|cut -d= -f2-`
      comopts=`$UM_GREP -i "$deck $type\_OPTS" $file|cut -d= -f2-`
*D fnlistopt.163,fnlistopt.164
      loopopts=`$UM_GREP -E -v "$type\_CMD|$type\_OPTS" $file|\
                    $UM_GREP -E "$istr.*$type\_" |\
*D fnlistopt.166
                    $UM_AWK '{print $2}'|sort -u`
*D fnlistopt.175
       optionfull=`$UM_GREP -E -i "^$deck *$opt=|^\+$deck *$opt=" $file`
*D fnlistopt.180
`$UM_GREP -E "^$istr.*$opt=|^\+$istr.*$opt=" $file|cut -d= -f2-`
*//-------------
*DECLARE fnmycut
*//-------------
*D fnmycut.56
  $UM_AWK -vstart=$1 -vend=$2 \
*//--------------
*DECLARE fnnewcom
*//--------------
*D fnnewcom.91,fnnewcom.94
                 $UM_GREP -E -v '^[<>] #|^[<>] $' |\
                 $UM_GREP -E  '^<|^>' |\
                 $UM_AWK -F= '{print $1}' |\
                 $UM_SED -e 's/\+//g' -e 's/[><] //g' -e 's/  */^/g' |\
*//------------
*DECLARE fupper
*//------------
*D fupper.55
  $UM_AWK '{print toupper($0)}'
*//-------------
*DECLARE getcdks
*//-------------
*D GSHBU404.67
$UM_GREP -E '^\*CALL ' $FILE | $UM_AWK '{print $2}' |\
*//-------------
*DECLARE getcomb
*//-------------
*D getcomb.76
  `cat $OBJXREF|$UM_GREP DEF_SWITCHES| $UM_SED 's/DEF_SWITCHES *//g'`
*D getcomb.86
DEFSIN=`$UM_AWK "/\*DEFINE/"'{print $2}' $UPDEFS |\
*D getcomb.95
echo $DEFSIN | fold -w50 -s | $UM_SED 's/^/defsin:  /g'
*D getcomb.100
  eval echo \$tmp_$def | $UM_GREP -E -v '^$'
*D getcomb.109
for section in `$UM_AWK /TITLE/'{print $1}' $OBJXREF | sort -u`
*D getcomb.120
    for defswitch in `$UM_AWK "/$section .*DEFS[ M]/"'{for (i=3; i<=NF;\
*//---------------
*DECLARE getdefsnu
*//---------------
*D GSHBU404.44,getdefsnu.64
$UM_GREP -E '^\*IF DEF|^\*ELSEIF' $FILE | $UM_AWK '{print $2}' |\
$UM_SED 's/DEF,//g' | tr -s "\054" "\012" | $UM_GREP -E -v '^OR|^AND'
*//--------------
*DECLARE getdefsu
*//--------------
*D GSHBU404.46,getdefsu.66
$UM_GREP -E '^\*IF|^\*ELSEIF' $FILE | $UM_AWK '{print $2}' |\
tr -s "\054" "\012" | $UM_GREP -E -v '^DEF|^-DEF|^OR|^AND'
*//---------------
*DECLARE getordefs
*//---------------
*D getordefs.52,getordefs.53
head -n 1 $FILE | $UM_GREP -E '^\*IF ' | $UM_AWK '{print $2}' |\
  $UM_GREP -E 'OR' |\
  $UM_GREP -E -v 'AND' | tr -s "," "\012" | $UM_GREP -E -v '^DEF|^OR'
*//----------------
*DECLARE mkexecxref
*//----------------
*D GAV1U405.121
$UM_SED -e "s/@c_low@/$c_low/g" -e "s/@c_low_u@/$c_low_u/g" \
*D GAV1U405.127
for section in `$UM_AWK /TITLE/'{print $1}' $XREFMID | sort -u`
*D GAV1U405.129
$UM_SED -f $SEDSCRIPT < $XREFMID > $XREFTMP
*//---------------
*DECLARE mkobjxref
*//---------------
*D GAV1U405.135
$UM_AWK '{print $0}
*D GAV1U405.140
$UM_SED -e "s/@host@/$BUILDHOST/g" -e "s/ *$//" $XREFTMP > $XREFMID
*D GAV1U405.142
$UM_SED -e "s/@host@/$BUILDHOST/g" -e "s/ *$//" $XREFIN > $XREFMID
*D GAV1U405.96
$UM_SED -e "s/@gn@/$gn/g" -e "s/@p1@/$p1/g" -e "s/@p2@/$p2/g" \
*D mkobjxref.404
ccomb=`$UM_AWK "/^COMPILE .*$BUILDHOST .*<*>/"'{for (i=3; i<=NF; i++)
*D mkobjxref.421
for section in `$UM_AWK /TITLE/'{print $1}' $XREFMID | sort -u`
*D mkobjxref.430
     $UM_AWK "/^$section .*BUILD .*$BUILDHOST/"'{print $4}' $XREFMID`
*D mkobjxref.441
  hdefstring=`$UM_AWK "/^SECTION .*$section/"'{for (i=3; i<=NF; i++)
*D mkobjxref.474
    defsm=`$UM_AWK "/$section .*DEFSM /"'{for (i=3; i<=NF; i++)
*D mkobjxref.547
  $UM_SED -f $SEDSCRIPT$i < $XREFMID > $XREFTMP
*//---------------
*DECLARE mkscripts
*//---------------
*D GLW3U402.87
          $UM_SED "s/^#\*/*/" $FILENAME.f > temp1
*D GLW3U402.88
          $UM_SED "s/^#+/+/" temp1 > temp2
*D mkscripts.258
      $UM_SED "s/ *$//" "$FILENAME".f > $LOCATION
*//----------------
*DECLARE qscasedisp
*//----------------
*D GKR1U404.8
      DATE_MADE=`ls -l $CURRENT_RQST_NAME|$UM_AWK '{print $6,$7,$8}'`
*D GLW1U401.634
              | $UM_AWK '{print $5}'`
*//------------
*DECLARE qsconf
*//------------
*D qsconf.401
    for file in `echo $xmodfiles | $UM_SED 's/,/ /g'`
*D qsconf.427
  sectfilt="`echo $* | $UM_SED -e 's/ /|/g' -e 's/,/|/g'`"
*D qsconf.486
decklist=`$UM_GREP -E -v '^#|^\@|^\+\@' $COMPVARS |\
*D qsconf.488
             $UM_SED 's/^+//g'|\
*D GSH6U404.729,qsconf.516
  loopexec=`$UM_GREP -E -v '^MACHINE|^#|^$' $EXECXREF|\
                 $UM_AWK '{print $1}'|\
                 sort -u|$UM_GREP -E -i $sectfilt`
*D qsconf.521
    $UM_GREP -E ^$exec $EXECXREF> $TMPXREF.$exec
*D qsconf.523,qsconf.524
`$UM_GREP -E \
  "^$exec *DEFS *$BUILDHOST|^$exec *DEFS *ALL" $TMPXREF.$exec|\
  $UM_SED 's/.* DEFS .* //g'|\
*D qsconf.526,qsconf.529
    loadlibs=`$UM_GREP -E "$exec *UTIL" $TMPXREF.$exec|\
                $UM_SED 's/.* UTIL *//g'|\
                $UM_AWK '{print $0","}'|\
                $UM_SED 's/,$//g'`
*D qsconf.532
      loadlibs=`echo $loadlibs | $UM_SED 's/,/ -l/g' |\
        $UM_SED 's/^/-l/g'`
*D qsconf.534,qsconf.535
    $UM_GREP -E \
      "^$exec *DECKC $BUILDHOST|^$exec *DECKC ALL" $TMPXREF.$exec|\
      $UM_SED 's/^'$exec' *DECKC *.* /*C /g' > $NUPTMPC.$exec
*D qsconf.536,qsconf.537
    $UM_GREP -E \
      "^$exec *DECKS $BUILDHOST|^$exec *DECKS ALL" $TMPXREF.$exec|\
      $UM_SED 's/^'$exec' *DECKS *.* /*C /g' > $NUPTMP.$exec
*D qsconf.550
        for file in `echo $cemodfiles | $UM_SED 's/,/ /g'`
*D GSH7U404.10,GSH7U404.11
        requiredfiles=`$UM_GREP -E '^\*C |^\*DECK' $NUPTMPC.$exec |\
 tr -s "," "\012" | $UM_SED 's/^\*C //g' | $UM_SED 's/^\*DECK//g' |\
*D qsconf.569
`ls|\
$UM_GREP -E -v "\.log$|^core\$|$exec\$|\.o\$|\.c\$|\.f\$|Makefile\$"`
*D qsconf.595
        for file in `echo $femodfiles | $UM_SED 's/,/ /g'`
*D GSH7U404.29,GSH7U404.30
        requiredfiles=`$UM_GREP -E '^\*C |^\*DECK' $NUPTMP.$exec |\
 tr -s "," "\012" | $UM_SED 's/^\*C //g' | $UM_SED 's/^\*DECK//g' |\
*D qsconf.614
`ls |\
 $UM_GREP -E -v "\.log$|^core\$|$exec\$|\.o\$|\.c\$|\.f\$|Makefile$"`
*D qsconf.636
    for file in `ls | $UM_GREP -E '\.f$|\.c$'`
*D qsconf.781
    `cat $OBJXREF|$UM_GREP DEF_SWITCHES| $UM_SED 's/DEF_SWITCHES *//g'`
*D qsconf.799,qsconf.801
  loopswitch=`$UM_GREP -E 'COMP_GEN_OPTS '$BUILDHOST $OBJXREF|\
                   $UM_SED 's/COMP_GEN_OPTS '$BUILDHOST' *//g'|\
                   $UM_GREP -E -i $CGOPTS`
*D qsconf.817,qsconf.818
    eval `echo $switch|$UM_AWK -F: '{print "tmp_"$2"="$1}'`
    eval `echo $switch|$UM_AWK -F: '{print "tmp_"$1"="$2}'`
*D GSH6U404.818,qsconf.832
  loopsect=`$UM_GREP -E -v $str $OBJXREF|\
                 $UM_AWK '{print $1}'|\
                 sort -u|$UM_GREP -E -i $sectfilt`
*D qsconf.837
    $UM_GREP -E -i ^$sect $OBJXREF > $TMPXREF.$sect
*D qsconf.840,qsconf.843
      buildtypes=`$UM_GREP -E \
         -i "^$sect BUILD $BUILDHOST" $TMPXREF.$sect|\
         $UM_SED 's/^.* BUILD '$BUILDHOST' *//g' |\
         $UM_SED 's/_.//g' |\
         expand| $UM_SED 's/  */ /g' | tr -s " " "\012"|\
*D qsconf.845,qsconf.846
      loopopts=`$UM_GREP -E \
         -i "^$sect BUILD $BUILDHOST" $TMPXREF.$sect|\
         $UM_SED 's/^.* BUILD '$BUILDHOST' *//g'`
*D qsconf.859
          test=`echo $opt |$UM_AWK -F_ '{print $1}'`
*D qsconf.862
            options="$options `echo $opt |\
                     $UM_AWK -F_ '{print "$tmp_"$2}'`"
*D qsconf.876
              $UM_AWK '{for (i=1 ; i < length($0) ; i=i+2) {
*D qsconf.887
          defmsg=`echo $def | $UM_SED 's/[^_]*_//g'`
*D qsconf.892
      defsdc=`echo $defsd | $UM_SED 's/ /,/g'`
*D qsconf.901,qsconf.902
      $UM_GREP -E -i "^$sect DECKC" $TMPXREF.$sect|\
        $UM_SED 's/^.* DECKC */*C /g' > $NUPTMPC.$sect
*D qsconf.904,qsconf.905
      $UM_GREP -E -i "^$sect DECKS" $TMPXREF.$sect|\
        $UM_SED 's/^.* DECKS */*C /g' > $NUPTMP.$sect
*D qsconf.951
          for file in `echo $csmodfiles | $UM_SED 's/,/ /g'`
*D qsconf.972
          `ls | $UM_GREP -E -v '\.log$|^core$|\.o$|\.c$|\.f$|Makefile'`
*D qsconf.1001
          for file in `echo $fsmodfiles | $UM_SED 's/,/ /g'`
*D qsconf.1022
          `ls | $UM_GREP -E -v '\.log$|^core$|\.o$|\.c$|\.f$|Makefile'`
*D qsconf.1043
      for file in `ls | $UM_GREP -E '\.f$|\.c$'`
*D qsconf.1144
      $UM_SED -f $SEDSCRIPT2 < $MAKEFILEINBOT \
*D qsconf.1165
      $UM_SED "s^@buildtype_list@^$makelistbt^g" < $MAKEFILEINMID \
*D qsconf.1179
    $UM_SED "s^@section_list@^$makelistsn^g" < $MAKEFILEINTOP > \
*//---------------
*DECLARE qslistobj
*//---------------
*D qslistobj.24,qslistobj.25
for switch in `$UM_GREP -E 'COMP_GEN_OPTS '$BUILDHOST $OBJXREF|\
                 $UM_SED 's/COMP_GEN_OPTS '$BUILDHOST' *//g'`
*D qslistobj.32
  `$UM_GREP DEF_SWITCHES $OBJXREF| $UM_SED 's/DEF_SWITCHES *//g'`
*D qslistobj.42,qslistobj.44
dirs=`$UM_GREP -E -v '^..._0A' $SECTMODE|\
      $UM_AWK -F: '{print tolower($1)"/@defdir@/$tmp_"tolower($2)}' |\
      $UM_SED 's/ //g'`
*D qslistobj.46,qslistobj.47
defs=`$UM_GREP -E -v '\*/|^$' $UPDEFS|\
        $UM_SED 's/\*DEFINE //g' |\
*D GSH8U404.6,GSH8U404.8
  mndefs="G0 "`$UM_GREP -E -i "^$sect DEFS |^$sect DEFSM " $OBJXREF|\
        $UM_SED -e 's/+[^ ]*//g' -e 's/#.*$//g' |\
        $UM_AWK -F"\040" '{for (i=3; i<=NF; i++)
*D qslistobj.85
  defdir=`echo $deflist | $UM_SED 's/ //g'`
*D qslistobj.86
  thedirs="$thedirs `echo $dir | $UM_SED s^@defdir@^$defdir^g`"
*//------------
*DECLARE qsmain
*//------------
*D GEX4U402.94
      for file in `ls | $UM_GREP -E -v '\.f$'`
*D GTS0U304.4
$UM_SED "s/ *: */=/" $FTXX >$FTXX.new
*D GPB0U305.1
  env | $UM_SED "s/=/=\"/" | $UM_SED "s/$/\"/"  >> $PAREXE
*D GPB0U305.2
  env | $UM_SED "s/=/=\"/" | $UM_SED "s/$/\"/"  >> $PAREXE
*//-----------------
*DECLARE qsmncompile
*//-----------------
*D GSH1U403.253
  list=`diff $DECKLIST $TMPLIST|$UM_GREP -E '^<'|$UM_AWK '{print $2}'|\
        sort -u`
*D GSH1U403.286
udecklist=`$UM_GREP -E -v '^#|^\@|^\+\@' $UCOMPVARS.tmp |\
*D GEX1U402.254
             $UM_SED 's/^+//g'|\
*D GEX1U402.257
for file in `ls | $UM_GREP -E '\.f$|\.c$'`
*D GSH1U403.409
    for file in `ls $symobjdir/$dir |$UM_GREP -E '\.o$'`
*//-------------
*DECLARE qsoasis
*//-------------
*D qsoasis.237
   RUNNINGSECS=`echo $2 86400 $3 | $UM_AWK '{print $1 * $2 + $3 } '`
*//----------------
*DECLARE qsresubmit
*//----------------
*D GTSU0400.4
  $UM_SED 's/ *= */=/' $2.tmp > $2
*//--------------
*DECLARE qsserver
*//--------------
*D GLW1U401.760
  VERSION=`echo $VN | $UM_SED 's/\./0/'`
*D GLW1U401.819
        TEST_AUTH=`$UM_GREP $RUNID $BKUP_AUTH`
*D GLW1U401.860
        REVIEW_PATH=`$UM_GREP $DM_REVIEW $DM_REVIEW_FILE | cut -f2 -d:`
*D GLW1U401.910,GLW1U401.911
      MAXBYTES=`$UM_GREP $IBM_ARCHNAME'_MAXBYTES' $ARCH_CNTL |\
                cut -f2 -d:`
      MAXFILES=`$UM_GREP $IBM_ARCHNAME'_MAXFILES' $ARCH_CNTL |\
                cut -f2 -d:`
*D GLW2U404.70
  $UM_GREP "stoprun: Operator" $ERRFLAG > $TEMP/$RUNID.stopped
*//-------------
*DECLARE stoprun
*//-------------
*D GSM0U403.69
    QSUBREQID=`$UM_AWK -F= /SUB_NQSREQUEST/'{print $2}' \
*D GSM0U403.81,GSM0U403.82
    QINFO=`qstat -a $QSUBREQID | $UM_AWK "/$QSUBREQID/"'{print $4}' |\
 $UM_SED 's/@.*//g`
*D GGH1U400.7
ERRFLAGS=`ls $TEMP/* |$UM_GREP $RUNID.errflag`
*//----------------
*DECLARE updscripts
*//----------------
*D GLW3U401.70
      $UM_SED "s/^\#\*/\*/" $i > temp1  #change leading "#*" to "*"
*D GLW1U403.16
      $UM_SED "s/^\#+/+/" temp1 > temp2 #change leading "#+" to "+"
*D GLW1U403.24
    $UM_SED "s/ *$//" "$i" > $SCRDIR/$i
