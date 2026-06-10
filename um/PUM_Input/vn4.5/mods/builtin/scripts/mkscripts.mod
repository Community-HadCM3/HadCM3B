*ID PXMKSCR
*/
*/ Allows mods to be passed to the scripts before they are extracted
*/ Extra platforms added to mkscripts
*/
*/-------------------
*DECLARE mkscripts
*I GSH1U403.5
#L     SCRMODS       -  mods for the scripts
*D GKR0U401.6
    if test "$SCRMODS" != ""
    then
      if test -s $SCRMODS
      then
        nupdate -d "$SCRDEFS" -p "$UMSL" -c "$FILENAME" -q "$DECKNAME" \
                -i "$SCRMODS"
      else
        nupdate -d "$SCRDEFS" -p "$UMSL" -c "$FILENAME" -q "$DECKNAME"
      fi
    else
      nupdate -d "$SCRDEFS" -p "$UMSL" -c "$FILENAME" -q "$DECKNAME"
    fi
*/
*D GAV3U405.58,GAV3U405.78
addcompileopts    :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
addcompileopts    :: f :: LINUX OTHER
allmods           :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
allmods           :: r :: LINUX OTHER
allcompfiles      :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
allcompfiles      :: r :: LINUX OTHER
ancil_mask        :: r :: METOCRAY
ancil_orog        :: r :: METOCRAY
ancil_ozone       :: r :: METOCRAY
ancil_slt         :: r :: METOCRAY
ancil_smow        :: r :: METOCRAY
ancil_sstice      :: r :: METOCRAY
ancil_top         :: r :: METOCRAY
ancil_vegsoil     :: r :: METOCRAY
archfail          :: r :: METOCRAY
autopp_tidyup     :: r :: METOCRAY
bcreconf          :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
bcreconf          :: u :: LINUX OTHER
camelot           :: r :: METOCRAY
camjobinfo        :: r :: METOCRAY
cdecks            :: s :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
cdecks            :: s :: LINUX OTHER
checkhdefs        :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
checkhdefs        :: f :: LINUX OTHER
comp_parse        :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
comp_parse        :: r :: LINUX OTHER
comp_specific     :: s :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
comp_specific     :: s :: LINUX OTHER
configure_all_sects :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
configure_all_sects :: i :: LINUX OTHER
configure_execs   :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
configure_execs   :: i :: LINUX OTHER
convpp            :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
convpp            :: u :: LINUX OTHER
copy2dest         :: r :: METOCRAY
cray2hds          :: r :: METOCRAY
createcomb        :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
createcomb        :: f :: LINUX OTHER
cumf              :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
cumf              :: u :: LINUX OTHER
exec_xref_base    :: s :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
exec_xref_base    :: s :: LINUX OTHER
expandpath        :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
expandpath        :: f :: LINUX OTHER
fieldop           :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fieldop           :: u :: LINUX OTHER
findstr           :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
findstr           :: f :: LINUX OTHER
flower            :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
flower            :: f :: LINUX OTHER
fnlistopt         :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fnlistopt         :: f :: LINUX OTHER
fnmycut           :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fnmycut           :: f :: LINUX OTHER
fnmydiff          :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fnmydiff          :: f :: LINUX OTHER
fnnewcom          :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fnnewcom          :: f :: LINUX OTHER
fnusage           :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fnusage           :: f :: LINUX OTHER
fupper            :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
fupper            :: f :: LINUX OTHER
gen_sed_string    :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
gen_sed_string    :: f :: LINUX OTHER
getarchdate       :: r :: METOCRAY
getfile           :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
getfile           :: r :: LINUX OTHER
hdstransfer       :: r :: METOCRAY
ieee              :: u :: METOCRAY CRAYPVP CRAYMPP
initxport         :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
initxport         :: f :: LINUX OTHER
load_parse        :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
load_parse        :: r :: LINUX OTHER
lower             :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
lower             :: f :: LINUX OTHER
makebc            :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makebc            :: u :: LINUX OTHER
makefile_in       :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefile_in       :: i :: LINUX OTHER
makefile_bot_in   :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefile_bot_in   :: i :: LINUX OTHER
makefile_exec_in  :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefile_exec_in  :: i :: LINUX OTHER
makefile_execmid_in :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefile_execmid_in :: i :: LINUX OTHER
makefile_mid_in   :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefile_mid_in   :: i :: LINUX OTHER
makefile_top_in   :: i :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefile_top_in   :: i :: LINUX OTHER
makefileu_comp_in :: s :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefileu_comp_in :: s :: LINUX OTHER
makefileu_link_in :: s :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
makefileu_link_in :: s :: LINUX OTHER
max               :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
max               :: f :: LINUX OTHER
mergecomb         :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
mergecomb         :: f :: LINUX OTHER
mergeum           :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
mergeum           :: u :: LINUX OTHER
mkcompvars        :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
mkcompvars        :: r :: LINUX OTHER
mkdirhier         :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
mkdirhier         :: f :: LINUX OTHER
mkobjxref         :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
mkobjxref         :: r :: LINUX OTHER
mkexecxref        :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
mkexecxref        :: r :: LINUX OTHER
newpphist         :: r :: METOCRAY
nocombinations    :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
nocombinations    :: f :: LINUX OTHER
obj_xref_base     :: s :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
obj_xref_base     :: s :: LINUX OTHER
ppcray2hds        :: r :: METOCRAY
pptoanc           :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
pptoanc           :: u :: LINUX OTHER
pumf              :: u :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
pumf              :: u :: LINUX OTHER
qscasedisp        :: r :: METOCRAY
qsoasis           :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsoasis           :: r :: LINUX OTHER
qscombine         :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qscombine         :: r :: LINUX OTHER
qsfinal           :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsfinal           :: r :: LINUX OTHER
qshistprint       :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qshistprint       :: r :: LINUX OTHER
qshistreset       :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qshistreset       :: r :: LINUX OTHER
qslistobj         :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qslistobj         :: r :: LINUX OTHER
qsmain            :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsmain            :: r :: LINUX OTHER
qsmaster          :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsmaster          :: r :: LINUX OTHER
qsmncompile       :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsmncompile       :: r :: LINUX OTHER
qsconf            :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsconf            :: r :: LINUX OTHER
qspickup          :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qspickup          :: r :: LINUX OTHER
qsprelim          :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsprelim          :: r :: LINUX OTHER
qsresubmit        :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsresubmit        :: r :: LINUX OTHER
qsserver          :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qsserver          :: r :: LINUX OTHER
qssetup           :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
qssetup           :: r :: LINUX OTHER
sortarray         :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
sortarray         :: f :: LINUX OTHER
restartinfo       :: r :: METOCRAY
stoprun           :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
stoprun           :: r :: LINUX OTHER
startrun          :: r :: METOCRAY
submitchk         :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
submitchk         :: r :: LINUX OTHER
updscripts        :: r :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
updscripts        :: r :: LINUX OTHER
upper             :: f :: METOCRAY CRAYPVP CRAYMPP HP DECALPHA SGI ++
upper             :: f :: LINUX OTHER
*I mkscripts.179
PREVFILE=""
MATCH=false
*I mkscripts.186
  if test ! \( "$FILENAME" = "$PREVFILE" -a "$MATCH" = "true" \)
  then
*I mkscripts.188
  MESSAGE=true
*I mkscripts.194
    if test "$NAME" = "++" -a "$MATCH" = "false"
    then
      MESSAGE=false
    fi
*I mkscripts.196
  if test "$MESSAGE" = "true"
  then
*I mkscripts.201
  fi
*D mkscripts.270
    if test "$MESSAGE" = "true"
    then
      echo ***NOTE: Script $FILENAME is not required on this platform
    fi
*I mkscripts.272
  fi
  PREVFILE=$FILENAME
