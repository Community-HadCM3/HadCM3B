*ID PXUNPACK
*/
*/ Revamp of unpackmodel, and associated files
*/ Includes build on SUN and INTLL
*/ Includes awk, sed, grep
*/ Includes figlet
*/
*PURGEDK unpackmodel
*/
*DECK unpackmodel
#!/bin/ksh
#LL---------------------------------------------------------------------
#LL  Script:  unpackmodel
#LL---------------------------------------------------------------------
#LL
#LL  Purpose: Generates scripts and global variables required for
#LL           building the unified model.
#LL
#LL  Current Owner: Anette Van der Wal
#LL  Reviewer:                Date of review:
#LL
#LL  Tested under OS version: Digital OSF1 V4.0
#LL  UM version no: 4.5(p)  Date of test: 22nd September 1999
#LL
#LL  History:
#LL   Model
#LL  version  Date      Modification history:
#LL    3.2    04/06/93  Original version (Paul Burton)
#LL    3.4    29/06/94  Changed directory structure
#LL                     Also modified header layout.  (Tracey Smith)
#LL    3.4    05/09/94  Removed makescritps step and changed
#LL                     install to Install (T Smith)
#LL    3.4    03/11/94  Remove #!/bin/sh  (T Smith)
#LL    3.4    18/01/95  Major rewrite for vn3.4 (T Smith)
#LL    3.5    07/02/95  Improved unpacking of the Portable model
#LL                             (Tracey Smith & Nicola Farnon)
#LL    4.0    07/02/95  Introduce option for other platforms to compile
#LL                     the UM scripts automatically. (N.Farnon)
#LL    4.1    16/04/96  Major simplification. (Mussadiq Ahmed)
#LL    4.1    20/05/96  Edited to enable use on Met Office C90
#LL                     G Henderson
#LL    4.1    13/05/96  Use nupdate to extract mkscripts(Mussadiq Ahmed)
#LL    4.2    14/10/96  Changes for T3E
#LL    4.3    26/02/97  unpackmodel changed for new build scripts
#LL                     Lexcon is no longer supported and has been
#LL                     removed. - Nicola Farnon
#LL    4.3    04/03/97  Replace buildhost type GENERIC with workstation
#LL                     specific buildhosts HP_f77 and Dec_f77. This was
#LL                     done to aid testing, by getting a system up and
#LL                     running, without making changes to the current
#LL                     compile system structure.  Hand edits to the
#LL                     obj_xref file will be required if a system which
#LL                     not supported directly is set up.
#LL    4.4    15/10/97  Add in step to create an obj_xref file for the
#LL                     platform the UM scripts are being installed
#LL                     upon.  (S Robertson)
#LL    4.4    18/11/97  remove the untarring of portable UM
#LL                     for external users (Mussadiq Ahmed)
#LL    4.4    10/11/97  Changed to use ${NPROC:-8} in setglobalvars
#LL                     in case NPROC overidden by user.  K Rogers
#LL    4.5    15/09/98  Removed UMVERSION, updated PROGDEFS. K Rogers
#LL    4.5    12/06/98  Changed FORT to FFORT, and added LLOAD and LOPTS
#LL                     Added "" around FOPTS, LOPTS and COPTS
#LL                     (A Van der Wal)
#LL    4.5    12/06/98  Reset PROGDEFS and remove redundant code
#LL                     Add F_C_LINK default values
#LL                     Add missing CRAY DEF question
#LL                     (A Van der Wal)
#LL    4.5    14/07/98  Added FPATH to setvars and setglobalvars
#LL    4.5    03/08/98  Additional questions for Fujitsu (A Van der Wal)
#LL    4.5(p) 22/09/99  Major re-write for portable vn4.5
#LL
#LL  Programming standard: UMDP 3, version 7
#LL
#LL  Project task:
#LL
#LL  Logical components covered:
#LL
#LL  External documentation: UMDP X4, version 7
#LL
#L   Interface and arguments:
#L
#L   unpackmodel
#L
#L   -------------------------------------------------------------------
#L
#L   Called by: None
#L   Calls    : setvars (note: setvars is created within this script)
#L            : makescripts
#L            : mkobjxref
#L            : mkexecxref
#L            : mkcompvars
#L
#L   Imports:
#L
#L   Exports:
#L     UMMACHINE        - machine UM will run on
#L     BUILDHOST        - a build name; machine name and compiler
#L     UM_SECTOR_SIZE   - size of disk sectors for well-formed I/O
#L     UM_HOME          - UM user home directory
#L     UMDIR		- main UM directory
#L     UM_TMP           - UM temporary directory
#L     MY_OUTPUT        - Output directory
#L     SCRMODS          - Mods for scripts, applied as they are unpacked
#L     NPROC            - Number of processors for parallel compiles
#L     CCOM_CMD         - c compiler name
#L     CCOM_OPTS        - c compiler options
#L     CCOM_OPTIM       - c compiler optimizations
#L     FCOM_CMD         - fortran compiler name
#L     FCOM_OPTS        - fortran compiler options
#L     FCOM_OPTIM       - fortran compiler optimizations
#L     LCOM_CMD         - load command
#L     LCOM_OPTS        - load options
#L     LCOM_PATH        - load path
#L     LCOM_LIBS        - load libraries
#L     COM_SPECIFIC     - file containing deck specific compile options
#L     FC_LINK          - fortran-C interface
#L     FRL8             - c equivalent of fortran real
#L     BIGEND           - is the platform bigendian
#L     USE_CRAY_NUPDATE - use cray version of nupdate?
#L     UPDATEVN		- nupdate version number
#L     UPDATEDIR        - directory containing nupdate directory
#L     UM_PE_LABEL      - label for the high memory PE (if applicable)
#L     PROGDEFS         - list of *DEFS for the source code
#L     (made up of FC_LINK, FRL8, MPP, MPPRECON, BLDNOMPP, CRAY,
#L      CRI_OPEN, T3E, T3D, FUJITSU, VECTLIB)
#L     SCRDEFS          - list of *DEFS for the scripts
#L     (made up of UMMACHINE, CRAYMPP, VECTLIB, MPP, CRAYF90)
#L     FPATH
#L
#L   Local variables:
#L     LOG              - output log file
#L     CONFIG           - confiuration file
#L     CONFIG_TMP       - temporary configuration file
#L     MACH_DEFS        - file of machine default answers
#L     FCTEST           - directory containing the fc_test utility
#L     FCTEST_TMP       - temporary file containing output from fc_test
#L     FIGLET           - directory containing the figlet source code
#L     FIGLET_UTIL      - directory where the figlet executable will go
#L     BIGEND_UTIL      - directory containing the bigend utility
#L     TMPFILE          - a temporary file
#L     ANSWER           - used to read user input
#L     FRL_SIZE         - size of a Fortran real
#L     USE_CONFIG       - use answers from the configuration file
#L     PLATFORM         - number of the chosen platform
#L     VALID            - signifies whether answer is valid
#L
#L End of header -------------------------------------------------------

#=======================================================================
# File names

set -a
VN=4.5

LOG=$HOME/unpack_$VN.log
CONFIG=$HOME/config_$VN.cache
CONFIG_TMP=$HOME/config_$VN.cache.tmp
FCTEST=\$UMDIR/vn$VN/utils/fc_test-1.1
FCTEST_TMP=$HOME/fctest_out
FIGLET=\$UMDIR/vn$VN/utils/figlet-2.2
FIGLET_UTIL=\$UMDIR/bin/figlet
BIGEND_UTIL=\$UMDIR/vn$VN/utils/bigend-1.1
UPDATE_DEF=0.4.9
TMPFILE=/tmp/um45unpack

FIRST=`echo $0 | cut -c1`
if test "$FIRST" = "/"; then
  MACH_PATH=`dirname $0`
else
  MACH_PATH="`pwd`/`dirname $0`"
fi
MACH_DEFS=$MACH_PATH/mach_defaults

#=======================================================================
# Functions

check_tf()
{
  # Checks for a true or false answer

  ANSWER=null
  DEFAULT=$1
  while test "$ANSWER" = "null"; do
    read ANSWER
    ANSWER=${ANSWER:-$DEFAULT}
    ANSWER=`echo $ANSWER | tr "[A-Z]" "[a-z]"`

    case $ANSWER in
      t | true  | y | yes ) ANSWER=true;;
      f | false | n | no  ) ANSWER=false;;
      q | quit  | x | exit) exit;;
      *                   ) ANSWER=null;;
    esac

    if test "$ANSWER" = "null"; then
      echo "Invalid response"
      echo "Please re-enter your answer"
    fi
  done
}

getvar()
{
  VARNAME=$1
  FILE=$2

  LINE=`grep "^${VARNAME}=" $FILE`
  CC=$?
  if test $CC -eq 0; then
    OUTVAR=`echo $LINE | cut -f2- -d"="`
    echo $OUTVAR
  else
    exit 1
  fi
}

testcc()
{
  CC=$1
  INFO=$2

  if test $CC -ne 0; then
    echo "Unpackmodel: An error has been detected whilst"
    echo "             $INFO"
    echo "Unpackmodel: Program terminating"
    exit 1
  fi
}


#=======================================================================
# Start

echo "--------------------------------------------------------"
echo "       UK MET. OFFICE UNIFIED MODEL VERSION $VN         "
echo "                                                        "
echo "Please read Document X4 - Guidelines for Building the   "
echo "Unified Model on External Systems - before continuing   "
echo "                                                        "
echo "Progress will be recorded in the file:                  "
echo "$LOG"
echo "                                                        "
echo "Where applicable, default answers are given in [] after "
echo "the question; hitting <return> will select the default  "
echo "                                                        "
echo "Default answers will be taken from the file:            "
echo "$CONFIG"
echo "if it exists, otherwise from                            "
echo "$MACH_DEFS"
echo "--------------------------------------------------------"
echo
echo "Press RETURN to continue..."
read ANSWER
echo

# Check if log file already exists

if test -s $LOG; then
  echo "$LOG exists"
  echo "Overwrite? [n]"
  check_tf n
  if test "$ANSWER" = "false"; then
    exit
  fi
  echo
fi

echo "Stage 0 - Preliminaries" >> $LOG
echo "-----------------------" >> $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 0.1: Check Machine Defaults File Exists           "
echo "--------------------------------------------------------"
echo

if test -s "$MACH_DEFS"; then
  chmod 755 $MACH_DEFS
  echo "Machine defaults file: $MACH_DEFS" >> $LOG
else
  echo "File $MACH_DEFS doesn't exist"
  echo "Please extract from umsl before proceeding"
  exit 1
fi

echo "--------------------------------------------------------"
echo " Step 0.2: Choose Source of Defaults                    "
echo "--------------------------------------------------------"
echo

USE_CONFIG=false
if test -s $CONFIG; then
  echo "$CONFIG exists"
  echo "Use the defaults from here? [y]"
  check_tf y
  USE_CONFIG=$ANSWER
  echo
fi

if test "$USE_CONFIG" = "true"; then
  echo "Defaults taken from $CONFIG" | tee -a $LOG
  PLATFORM=`getvar PLATFORM $CONFIG`
else
  echo "Defaults taken from $MACH_DEFS" | tee -a $LOG
  rm -rf $CONFIG
  PLATFORM=1
  SKIP_QUESTIONS="false"
fi
echo

if test "$USE_CONFIG" = "true"; then

  echo "--------------------------------------------------------"
  echo " Step 0.3: Choose Quick or Slow Unpack                  "
  echo "--------------------------------------------------------"
  echo
  echo "Unpack the UM, taking answers directly from"
  echo "${CONFIG}? [n]"
  check_tf n
  if test "$ANSWER" = "false"; then
    SKIP_QUESTIONS="false"
  else
    SKIP_QUESTIONS="true"
  fi
fi

echo "Portable Unified Model vn$VN unpacking started on `date`" > $LOG
echo >> $LOG
echo >> $LOG

if test "$SKIP_QUESTIONS" = "false"; then

echo "Stage 1 - Machine Type, Directory Structure, Mods and Paths" \
     >> $LOG
echo "-----------------------------------------------------------" \
     >> $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 1.1: Select Machine Type                          "
echo "--------------------------------------------------------"
echo
echo "Please select a platform from the list of supported"
echo "platforms below: [$PLATFORM]"
echo
echo "1) Cray T3E (Met Office only)"
echo "2) T3E (Generic)"
echo "3) Cray Parallel Vector Processor"
echo "4) Hewlett Packard Workstation"
echo "5) Dec Alpha Workstation"
echo "6) SGI Origin/Octane"
echo "7) Linux x86 using Fujitsu Fortran90 compiler"
echo "8) Other"
echo "x) Exit script"
echo

VALID=null
while test "$VALID" = "null"
do
  read ANSWER
  ANSWER=${ANSWER:-$PLATFORM}

  case $ANSWER in
    [1-8] ) if test "$ANSWER" != "$PLATFORM" -a "$USE_CONFIG" = "true"
            then
              echo "Platform has changed since last build"
              echo "Cannot use defaults from $CONFIG"
              echo "Removing $CONFIG"
              echo "OVERRULE: Defaults taken from $MACH_DEFS" >> $LOG
              rm $CONFIG
            fi
            if test ! -s $CONFIG; then
              $MACH_DEFS $ANSWER $CONFIG
            fi
            VALID="true";;
    X | x ) exit;;
    *     ) echo "Invalid response"
            echo "Please re-enter your answer";;
  esac
done

cat > $CONFIG_TMP <<EOF
PLATFORM=$ANSWER
EOF

UMMACHINE=`getvar UMMACHINE $CONFIG`
cat >> $CONFIG_TMP <<EOF
UMMACHINE=$UMMACHINE
EOF

echo "UM Machine set to $UMMACHINE" >> $LOG
echo >> $LOG

# Get UM_SECTOR_SIZE and BUILDHOST. These are set values

UM_SECTOR_SIZE=`getvar UM_SECTOR_SIZE $CONFIG`
BUILDHOST=`getvar BUILDHOST $CONFIG`

cat >> $CONFIG_TMP <<EOF
UM_SECTOR_SIZE=$UM_SECTOR_SIZE
BUILDHOST=$BUILDHOST
EOF

if test "$UMMACHINE" != "METOCRAY"
then

  echo "--------------------------------------------------------"
  echo " Step 1.2: Build Directory Structure                    "
  echo "--------------------------------------------------------"
  echo

  # Set UM directories

  UM_HOME=`getvar UM_HOME $CONFIG`
  echo "Enter UM_HOME [$UM_HOME]"
  read ANSWER
  ANSWER=`eval "echo $ANSWER"`
  UM_HOME=${ANSWER:-$UM_HOME}
  cat >> $CONFIG_TMP <<EOF
UM_HOME=$UM_HOME
EOF

  if test ! -d $UM_HOME; then
    mkdir $UM_HOME
  fi

  echo "The UM home directory has been located at" >> $LOG
  echo "$UM_HOME" >> $LOG
  echo

  UMDIR=`getvar UMDIR $CONFIG`
  UMDIR=`eval "echo $UMDIR"`
  echo "Enter UMDIR [$UMDIR]"
  read ANSWER
  ANSWER=`eval "echo $ANSWER"`
  UMDIR=${ANSWER:-$UMDIR}
  cat >> $CONFIG_TMP <<EOF
UMDIR=$UMDIR
EOF
  export UMDIR

  if test ! -d $UMDIR; then
    mkdir $UMDIR
  fi

  echo "The main UM directory has been located at" >> $LOG
  echo "$UMDIR" >> $LOG
  echo

  UMTEST=`getvar UMTEST $CONFIG`
  UMTEST=`eval "echo $UMTEST"`
  echo "Enter UMTEST [$UMTEST]"
  read ANSWER
  ANSWER=`eval "echo $ANSWER"`
  UMTEST=${ANSWER:-$UMTEST}
  cat >> $CONFIG_TMP <<EOF
UMTEST=$UMTEST
EOF
  export UMTEST

  if test ! -d $UMTEST; then
    mkdir $UMTEST
  fi

  echo "The UM test directory has been located at" >> $LOG
  echo "$UMTEST" >> $LOG
  echo

  # Directories which will change for each user

  MY_UMHOME=`getvar MY_UMHOME $CONFIG`
  echo "Enter MY_UMHOME [$MY_UMHOME]"
  read ANSWER
  MY_UMHOME=${ANSWER:-$MY_UMHOME}
  cat >> $CONFIG_TMP <<EOF
MY_UMHOME=$MY_UMHOME
EOF

  echo "The user UM home directory has been located at" >> $LOG
  echo "$MY_UMHOME" >> $LOG
  echo

  UM_TMP=`getvar UM_TMP $CONFIG`
  echo "Enter UM_TMP [$UM_TMP]"
  read ANSWER
  UM_TMP=${ANSWER:-$UM_TMP}
  cat >> $CONFIG_TMP <<EOF
UM_TMP=$UM_TMP
EOF

  echo "The UM temporary directory has been located at" >> $LOG
  echo "$UM_TMP" >> $LOG
  echo

  MY_OUTPUT=`getvar MY_OUTPUT $CONFIG`
  echo "Enter MY_OUTPUT [$MY_OUTPUT]"
  read ANSWER
  MY_OUTPUT=${ANSWER:-$MY_OUTPUT}
  cat >> $CONFIG_TMP <<EOF
MY_OUTPUT=$MY_OUTPUT
EOF

  echo "The user output directory has been located at" >> $LOG
  echo "$MY_OUTPUT" >> $LOG
  echo

  if test ! -d $UMDIR/bin; then
    mkdir $UMDIR/bin
  fi

  echo "The UM bin directory is" >> $LOG
  echo "$UMDIR/bin" >> $LOG
  echo
  echo >> $LOG

  echo "--------------------------------------------------------"
  echo " Step 1.3: Script Modifications                         "
  echo "--------------------------------------------------------"
  echo

  SCRMODS=`getvar SCRMODS $CONFIG`
  echo "Enter SCRMODS, the file containing any mods for the"
  echo "scripts [$SCRMODS]"
  read ANSWER
  ANSWER=`eval "echo $ANSWER"`
  SCRMODS=${ANSWER:-$SCRMODS}
  cat >> $CONFIG_TMP <<EOF
SCRMODS=$SCRMODS
EOF

  if test -z "$SCRMODS"; then
    echo "Not using script mods" >> $LOG
  else
    echo "Using script mods from file" >> $LOG
    echo "$SCRMODS" >> $LOG
  fi
  echo >> $LOG
  echo

  echo "--------------------------------------------------------"
  echo " Step 1.4: Utility PATHs                                "
  echo "--------------------------------------------------------"
  echo

  UM_AWK=`whence awk`
  UM_SED=`whence sed`
  UM_GREP=`whence grep`

  echo "Change the default location ($UM_AWK) of awk? [n]"
  check_tf n
  CHANGE_AWK=$ANSWER

  if test "$CHANGE_AWK" = "true"; then
    UM_AWK=`getvar UM_AWK $CONFIG`
    echo "Enter UM_AWK, the path and name of the awk utility"
    echo "[$UM_AWK]"
    read ANSWER
    ANSWER=`eval "echo $ANSWER"`
    UM_AWK=${ANSWER:-$UM_AWK}
  fi

  echo "Change the default location ($UM_SED) of sed? [n]"
  check_tf n
  CHANGE_SED=$ANSWER

  if test "$CHANGE_SED" = "true"; then
    UM_SED=`getvar UM_SED $CONFIG`
    echo "Enter UM_SED, the path and name of the sed utility"
    echo "[$UM_SED]"
    read ANSWER
    ANSWER=`eval "echo $ANSWER"`
    UM_SED=${ANSWER:-$UM_SED}
  fi

  echo "Change the default location ($UM_GREP) of grep? [n]"
  check_tf n
  CHANGE_GREP=$ANSWER

  if test "$CHANGE_GREP" = "true"; then
    UM_GREP=`getvar UM_GREP $CONFIG`
    echo "Enter UM_GREP, the path and name of the grep utility"
    echo "[$UM_GREP]"
    read ANSWER
    ANSWER=`eval "echo $ANSWER"`
    UM_GREP=${ANSWER:-$UM_GREP}
  fi

else
  UM_AWK=`whence awk`
  UM_SED=`whence sed`
  UM_GREP=`whence grep`
fi

echo "The awk utility is $UM_AWK " >> $LOG
echo "The sed utility is $UM_SED " >> $LOG
echo "The grep utility is $UM_GREP " >> $LOG
echo >> $LOG

cat >> $CONFIG_TMP <<EOF
UM_AWK=$UM_AWK
UM_SED=$UM_SED
UM_GREP=$UM_GREP
EOF

#=======================================================================

echo "Stage 2 - Compiler Options / Software Management" >> $LOG
echo "------------------------------------------------" >> $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 2.1: Select Number of Parallel Compilations       "
echo "--------------------------------------------------------"
echo

NPROC=`getvar NPROC $CONFIG`
echo "Please select the number of compilations that can run"
echo "in parallel on your machine [$NPROC]"
read ANSWER
NPROC=${ANSWER:-$NPROC}
cat >> $CONFIG_TMP <<EOF
NPROC=$NPROC
EOF

echo "The number of parallel compilations is set to $NPROC" >> $LOG
echo >> $LOG
echo

echo "--------------------------------------------------------"
echo " Step 2.2: Compilers & Options                          "
echo "--------------------------------------------------------"
echo

# C compiler

CCOM_CMD=`getvar CCOM_CMD $CONFIG`
echo "Enter the name of your C compiler [$CCOM_CMD]" | tee -a $LOG
read ANSWER
CCOM_CMD=${ANSWER:-$CCOM_CMD}
echo "Answer: $CCOM_CMD" >> $LOG
cat >> $CONFIG_TMP <<EOF
CCOM_CMD=$CCOM_CMD
EOF

CCOM_OPTS=`getvar CCOM_OPTS $CONFIG`
echo "Enter the C compiler options [$CCOM_OPTS]" | tee -a $LOG
read "ANSWER"
CCOM_OPTS="${ANSWER:-$CCOM_OPTS}"
echo "Answer: $CCOM_OPTS" >> $LOG
cat >> $CONFIG_TMP <<EOF
CCOM_OPTS=$CCOM_OPTS
EOF

CCOM_OPTIM=`getvar CCOM_OPTIM $CONFIG`
echo "Enter the C compiler optimizations [$CCOM_OPTIM]" | tee -a $LOG
read "ANSWER"
CCOM_OPTIM="${ANSWER:-$CCOM_OPTIM}"
echo "Answer: $CCOM_OPTIM" >> $LOG
cat >> $CONFIG_TMP <<EOF
CCOM_OPTIM=$CCOM_OPTIM
EOF

# Fortran compiler

FCOM_CMD=`getvar FCOM_CMD $CONFIG`
echo "Enter the name of your Fortran compiler [$FCOM_CMD]"  | \
  tee -a $LOG
read ANSWER
FCOM_CMD=${ANSWER:-$FCOM_CMD}
echo "Answer: $FCOM_CMD" >> $LOG
cat >> $CONFIG_TMP <<EOF
FCOM_CMD=$FCOM_CMD
EOF

FCOM_OPTS=`getvar FCOM_OPTS $CONFIG`
echo "Enter the Fortran compiler options [$FCOM_OPTS]" | tee -a $LOG
read "ANSWER"
FCOM_OPTS="${ANSWER:-$FCOM_OPTS}"
echo "Answer: $FCOM_OPTS" >> $LOG
cat >> $CONFIG_TMP <<EOF
FCOM_OPTS=$FCOM_OPTS
EOF

FCOM_OPTIM=`getvar FCOM_OPTIM $CONFIG`
echo "Enter the Fortran compiler optimizations [$FCOM_OPTIM]" | \
  tee -a $LOG
read "ANSWER"
FCOM_OPTIM="${ANSWER:-$FCOM_OPTIM}"
echo "Answer: $FCOM_OPTIM" >> $LOG
cat >> $CONFIG_TMP <<EOF
FCOM_OPTIM=$FCOM_OPTIM
EOF

# Linker

LCOM_CMD=`getvar LCOM_CMD $CONFIG`
echo "Enter the name of your linker [$LCOM_CMD]" | tee -a $LOG
read ANSWER
LCOM_CMD=${ANSWER:-$LCOM_CMD}
echo "Answer: $LCOM_CMD" >> $LOG
cat >> $CONFIG_TMP <<EOF
LCOM_CMD=$LCOM_CMD
EOF

LCOM_OPTS=`getvar LCOM_OPTS $CONFIG`
echo "Enter the linker options [$LCOM_OPTS]" | tee -a $LOG
read "ANSWER"
LCOM_OPTS="${ANSWER:-$LCOM_OPTS}"
echo "Answer: $LCOM_OPTS" >> $LOG
cat >> $CONFIG_TMP <<EOF
LCOM_OPTS=$LCOM_OPTS
EOF

LCOM_PATH=`getvar LCOM_PATH $CONFIG`
echo "Enter any library path options [$LCOM_PATH]" | tee -a $LOG
read "ANSWER"
LCOM_PATH="${ANSWER:-$LCOM_PATH}"
echo "Answer: $LCOM_PATH" >> $LOG
cat >> $CONFIG_TMP <<EOF
LCOM_PATH=$LCOM_PATH
EOF

LCOM_LIBS=`getvar LCOM_LIBS $CONFIG`
echo "Enter any library options [$LCOM_LIBS]" | tee -a $LOG
read "ANSWER"
LCOM_LIBS="${ANSWER:-$LCOM_LIBS}"
echo "Answer: $LCOM_LIBS" >> $LOG
cat >> $CONFIG_TMP <<EOF
LCOM_LIBS=$LCOM_LIBS
EOF

COM_SPECIFIC=`getvar COM_SPECIFIC $CONFIG`
echo "Enter the file (with full path) containing any compile" | \
  tee -a $LOG
echo "options for specific decks [$COM_SPECIFIC]" | tee -a $LOG
read ANSWER
COM_SPECIFIC=${ANSWER:-`eval "echo $COM_SPECIFIC"`}
echo "Answer: $COM_SPECIFIC" >> $LOG
cat >> $CONFIG_TMP <<EOF
COM_SPECIFIC=$COM_SPECIFIC
EOF

echo >> $LOG
echo

echo "--------------------------------------------------------"
echo " Step 2.3: Fortran/C Interface and Wordlength           "
echo "--------------------------------------------------------"
echo

echo "The interface and wordlength can be calculated, or the"
echo "defaults can be used. Do the calculations? [y]"
check_tf y

if test "$ANSWER" = "true"; then
  echo "Calculating...please wait"
  echo

  FCTEST=`eval "echo $FCTEST"`
  cd $FCTEST
  make clean 2>/dev/null
  make > $FCTEST_TMP
  CC=$?
  testcc $CC "running fc_test"

  FC_LINK=`getvar FC_LINK $FCTEST_TMP`
  FRL8=`getvar FRL8 $FCTEST_TMP`
  INTLL=`getvar INTLL $FCTEST_TMP`
  BIGEND=`getvar BIGEND $FCTEST_TMP`
  FRL_SIZE=`getvar FRL_SIZE $FCTEST_TMP`
  cd - 1>/dev/null 2>&1

  if test "$FRL8" = "null"; then
    FRL8=`getvar FRL8 $CONFIG`
  fi
  if test "$INTLL" = "null"; then
    INTLL=`getvar INTLL $CONFIG`
  fi
  if test "$BIGEND" = "null"; then
    BIGEND=`getvar BIGEND $CONFIG`
  fi
  if test "$FRL_SIZ" = "null"; then
    FRL_SIZE=`getvar FRL_SIZE $CONFIG`
  fi
  rm $FCTEST_TMP

else
  FC_LINK=`getvar FC_LINK $CONFIG`
  FRL8=`getvar FRL8 $CONFIG`
  INTLL=`getvar INTLL $CONFIG`
  BIGEND=`getvar BIGEND $CONFIG`
  FRL_SIZE=`getvar FRL_SIZE $CONFIG`
fi

if test "$FC_LINK" = "null"; then
  testcc 1 "setting FC_LINK"
fi
if test "$FRL8" = "null"; then
  testcc 1 "setting FRL8"
fi
if test "$INTLL" = "null"; then
  testcc 1 "setting INTLL"
fi
if test "$BIGEND" = "null"; then
  testcc 1 "setting BIGEND"
fi
if test "$FRL_SIZE" = "null"; then
  testcc 1 "setting FRL_SIZE"
fi

case "$FC_LINK" in
  "C_UP"    ) FC_PHRASE="upper case";;
  "C_LOW"   ) FC_PHRASE="lower case";;
  "C_LOW_U" ) FC_PHRASE="lower case with trailing underscore";;
esac

cat >> $CONFIG_TMP <<EOF
FC_LINK=$FC_LINK
EOF

case "$FRL8" in
  "true"  ) FRL8_PHRASE="double";;
  "false" ) FRL8_PHRASE="float";;
esac

cat >> $CONFIG_TMP <<EOF
FRL8=$FRL8
EOF

if test "$FRL8" = "true"; then
  case "$INTLL" in
    "true"  ) INTLL_PHRASE="long long";;
    "false" ) INTLL_PHRASE="long";;
  esac
else
  INTLL_PHRASE="int"
fi

cat >> $CONFIG_TMP <<EOF
INTLL=$INTLL
EOF

case "$BIGEND" in
  "true"  ) BIGEND_PHRASE="big-endian";;
  "false" ) BIGEND_PHRASE="little-endian";;
esac

cat >> $CONFIG_TMP <<EOF
BIGEND=$BIGEND
EOF

cat >> $CONFIG_TMP <<EOF
FRL_SIZE=$FRL_SIZE
EOF

echo "Using the chosen compilers and options, on this platform:" >> $LOG
echo "(a) Fortran will interface with C routines which have" >> $LOG
echo "    names in $FC_PHRASE" >> $LOG
echo "(b) A C $FRL8_PHRASE has equivalent wordlength to a" >> $LOG
echo "    Fortran real" >> $LOG
echo "(c) A C $INTLL_PHRASE has equivalent wordlength to a" >> $LOG
echo "    Fortran integer" >> $LOG
echo "(d) The data representation is $BIGEND_PHRASE" >> $LOG
echo "(e) Fortran REAL's are $FRL_SIZE bits long" >> $LOG
echo >> $LOG
echo

ANSI_C=`getvar ANSI_C $CONFIG`
if test "$BIGEND" = "false"; then

  echo "This platform requires data to be little-endian" | tee -a $LOG
  echo "The bigend utility is required" | tee -a $LOG
  echo "Enter the C compiler flag for ANSI compliance [$ANSI_C]" \
        | tee -a $LOG

  read "ANSWER"
  ANSI_C="${ANSWER:-$ANSI_C}"
  echo "Answer: $ANSI_C" >> $LOG

  BIGEND_UTIL=`eval "echo $BIGEND_UTIL"`
  cd $BIGEND_UTIL
  echo "Compiling the bigend utility...please wait"
  $CCOM_CMD $ANSI_C bigend.c -o bigend
  CC=$?
  testcc $CC "compiling bigend"

  echo "Linking the bigend executable to \$UMDIR/bin" | \
        tee -a $LOG
  ln -sf $BIGEND_UTIL/bigend $UMDIR/bin 2>/dev/null
  cd - 1>/dev/null 2>&1
  echo

fi

cat >> $CONFIG_TMP <<EOF
ANSI_C=$ANSI_C
EOF

echo "--------------------------------------------------------"
echo " Step 2.4: Nupdate Software Manager                     "
echo "--------------------------------------------------------"
echo

echo "There are 2 flavours of nupdate:-"
echo "(1) Cray - recommended for Cray"
echo "(2) Portable - not tested on Cray"
echo "You should use one or the other"

USE_CRAY_NUPDATE=`getvar USE_CRAY_NUPDATE $CONFIG`
echo "Use Cray nupdate? [$USE_CRAY_NUPDATE]" | tee -a $LOG
check_tf $USE_CRAY_NUPDATE
USE_CRAY_NUPDATE=$ANSWER
echo "Answer: $USE_CRAY_NUPDATE" >> $LOG
cat >> $CONFIG_TMP <<EOF
USE_CRAY_NUPDATE=$USE_CRAY_NUPDATE
EOF

echo

if test "$USE_CRAY_NUPDATE" = "false"; then
  UPDATEVN=`getvar UPDATEVN $CONFIG`
  echo "The supplied version of portable nupdate is $UPDATE_DEF"
  echo "If you wish to use another version, enter it here [$UPDATEVN]"
  read ANSWER
  UPDATEVN=${ANSWER:-$UPDATEVN}
  cat >> $CONFIG_TMP <<EOF
UPDATEVN=$UPDATEVN
EOF

  echo

  UPDATEDIR=`getvar UPDATEDIR $CONFIG`
  echo "Enter the directory containing the top level nupdate"
  echo "directory [$UPDATEDIR]"
  read ANSWER
  ANSWER=`eval "echo $ANSWER"`
  UPDATEDIR=${ANSWER:-`eval "echo $UPDATEDIR"`}
  cat >> $CONFIG_TMP <<EOF
UPDATEDIR=$UPDATEDIR
EOF

  echo
else
  UPDATEDIR=`getvar UPDATEDIR $CONFIG`
  echo "Enter the directory containing the nupdate"
  echo "executable [$UPDATEDIR]"
  read ANSWER
  ANSWER=`eval "echo $ANSWER"`
  UPDATEDIR=${ANSWER:-`eval "echo $UPDATEDIR"`}
  cat >> $CONFIG_TMP <<EOF
UPDATEDIR=$UPDATEDIR
EOF
  if test ! -z "$UPDATEDIR"; then
    if test "$UPDATEDIR" != "$UMDIR/bin"; then
      echo "Linking the nupdate executable to \$UMDIR/bin" | \
        tee -a $LOG
      ln -sf $UPDATEDIR/nupdate $UMDIR/bin 2>/dev/null
    fi
  fi
fi
echo >> $LOG
echo

if test "$UMMACHINE" != "METOCRAY"; then

  whence banner 1>/dev/null 2>&1
  CC=$?

  if test $CC -ne 0; then

    echo "--------------------------------------------------------"
    echo " Step 2.5: Banner Command                               "
    echo "--------------------------------------------------------"
    echo

    echo "The banner command is not available on this platform"
    echo "Please wait whilst the figlet utility is compiled"

    FIGLET=`eval "echo $FIGLET"`
    cd $FIGLET
    FIGLET_UTIL=`eval "echo $FIGLET_UTIL"`
    export FIGLET_UTIL
    make clean 2>/dev/null
    make install
    CC=$?
    testcc $CC "compiling figlet"
    cd -

    echo "Linking the figlet executable to \$UMDIR/bin/banner" | \
        tee -a $LOG
    echo >> $LOG
    ln -sf $FIGLET_UTIL/figlet $UMDIR/bin/banner 2>/dev/null
    testcc $CC "linking figlet"
  fi
fi

#=======================================================================

echo "Stage 3 - Platform Definitions" >> $LOG
echo "------------------------------" >> $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 3.1: Execution Mode                               "
echo "--------------------------------------------------------"
echo

MPP=`getvar MPP $CONFIG`
echo "Build the MPP code? [$MPP]" | tee -a $LOG
check_tf $MPP
MPP=$ANSWER
MPPRECON=$MPP
echo "Answer: $MPP" >> $LOG
  cat >> $CONFIG_TMP <<EOF
MPP=$MPP
MPPRECON=$MPPRECON
EOF

echo

BLDNOMPP=`getvar BLDNOMPP $CONFIG`
echo "Build the non-MPP code? [$BLDNOMPP]" | tee -a $LOG
check_tf $BLDNOMPP
BLDNOMPP=$ANSWER
echo "Answer: $BLDNOMPP" >> $LOG
  cat >> $CONFIG_TMP <<EOF
BLDNOMPP=$BLDNOMPP
EOF

echo
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 3.2: Platform questions for machine OTHER         "
echo "--------------------------------------------------------"
echo

CRAY=`getvar CRAY $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine a CRAY supercomputer? [$CRAY]" | tee -a $LOG
  check_tf $CRAY
  CRAY=$ANSWER
  echo "Answer: $CRAY" >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
CRAY=$CRAY
EOF

T3E=`getvar T3E $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine a T3E? [$T3E]" | tee -a $LOG
  check_tf $T3E
  T3E=$ANSWER
  echo "Answer: $T3E" >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
T3E=$T3E
EOF

T3D=`getvar T3D $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine a T3D? [$T3D]" | tee -a $LOG
  check_tf $T3D
  T3D=$ANSWER
  echo "Answer: $T3D" >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
T3D=$T3D
EOF

FUJITSU=`getvar FUJITSU $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine a Fujitsu VPP? [$FUJITSU]" | tee -a $LOG
  check_tf $FUJITSU
  FUJITSU=$ANSWER
  echo "Answer: $FUJITSU" >> $LOG
  echo
  echo >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
FUJITSU=$FUJITSU
EOF

SGI=`getvar SGI $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine a SGI Origin? [$SGI]" | tee -a $LOG
  check_tf $SGI
  SGI=$ANSWER
  echo "Answer: $SGI" >> $LOG
  echo
  echo >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
SGI=$SGI
EOF

SUN=`getvar SUN $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine a Sun? [$SUN]" | tee -a $LOG
  check_tf $SUN
  SUN=$ANSWER
  echo "Answer: $SUN" >> $LOG
  echo
  echo >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
SUN=$SUN
EOF

LINUX=`getvar LINUX $CONFIG`
if test "$UMMACHINE" = "OTHER"; then
  echo "Is this machine an x86 Linux? [$LINUX]" | tee -a $LOG
  check_tf $LINUX
  LINUX=$ANSWER
  echo "Answer: $LINUX" >> $LOG
  echo
  echo >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
LINUX=$LINUX
EOF

echo "--------------------------------------------------------"
echo " Step 3.3: Platform specifics (T3E & MPP machines only) "
echo "--------------------------------------------------------"
echo

VECTLIB=`getvar VECTLIB $CONFIG`
if test "$T3E" = "true"; then
  VECTLIBNAME=_vect
  echo "Some Cray T3E machines have a fast vector library" | tee -a $LOG
  echo "called lib${VECTLIBNAME}.a" | tee -a $LOG
  echo "Would you like to use this library? [$VECTLIB]" | tee -a $LOG
  check_tf $VECTLIB
  VECTLIB=$ANSWER
  echo "Answer: $VECTLIB" >> $LOG
  echo
  echo >> $LOG

  if test "$VECTLIB" = "true"; then

    # Test for vector library in LCOM_LIBS and add if necessary
    ADDLIB=`echo $LCOM_LIBS | grep $VECTLIBNAME`
    if test -z "$ADDLIB"; then
      echo "The fast vector library is not in the list of libraries"
      echo "which will be passed to the loader"
      echo "Adding it to the list..."
      echo
      sed "s/LCOM_LIBS=/LCOM_LIBS=-l$VECTLIBNAME /" $CONFIG_TMP > \
        $TMPFILE
      mv $TMPFILE $CONFIG_TMP
      LCOM_LIBS=`getvar LCOM_LIBS $CONFIG_TMP`
      echo "LCOM_LIBS updated to $LCOM_LIBS" >> $LOG
    fi

    # Add extra library path if required
    echo "Please enter the pathname (no -L) of lib${VECTLIBNAME}.a" \
      | tee -a $LOG
    echo "if it is neither in a default library location"
    echo "nor in the list below:"
    echo $LCOM_PATH
    read ANSWER
    ANSWER=`eval "echo $ANSWER"`
    echo "Answer: $ANSWER" >> $LOG

    if test ! -z "$ANSWER"; then
      ADDPATH=`echo $LCOM_PATH | grep $ANSWER`
      if test -z "$ADDPATH"; then
        sed "s%LCOM_PATH=%LCOM_PATH=-L$ANSWER %" $CONFIG_TMP > $TMPFILE
        mv $TMPFILE $CONFIG_TMP
        LCOM_PATH=`getvar LCOM_PATH $CONFIG_TMP`
        echo "LCOM_PATH updated to $LCOM_PATH" >> $LOG
      fi
    fi
    echo >> $LOG
  fi
fi
cat >> $CONFIG_TMP <<EOF
VECTLIB=$VECTLIB
EOF

echo

UM_PE_LABEL=`getvar UM_PE_LABEL $CONFIG`
if test "$MPP" = "true"; then
  echo "Some MPP machines have a labelled high memory PE" | tee -a $LOG
  echo "Enter the label for this PE" [$UM_PE_LABEL] | tee -a $LOG
  read ANSWER
  UM_PE_LABEL=${ANSWER:-$UM_PE_LABEL}
  echo "Answer: $UM_PE_LABEL" >> $LOG
  echo
  echo >> $LOG
fi
cat >> $CONFIG_TMP <<EOF
UM_PE_LABEL=$UM_PE_LABEL
EOF

#=======================================================================

if test "$UMMACHINE" != "METOCRAY"; then
  echo "Stage 4 - Directory Location" >> $LOG
  echo "----------------------------" >> $LOG
  echo >> $LOG

  echo "--------------------------------------------------------"
  echo " Step 4.1: Locate UMPL & UMSL                           "
  echo "--------------------------------------------------------"
  echo

  echo "Locating program (umpl) and script (umsl) libraries"
  echo
  if test "$USE_CRAY_NUPDATE" = "false"; then

    cd $UMDIR/vn$VN/source

    if test -d umpl.dir -a ! -d umpl; then
      if test -f umpl; then
        mv umpl umpl.file
        testcc $? "moving umpl to umpl.file"
      fi
      mv umpl.dir umpl
      testcc $? "moving umpl.dir to umpl"
    fi
    if test -d umsl.dir -a ! -d umsl; then
      if test -f umsl; then
        mv umsl umsl.file
        testcc $? "moving umsl to umsl.file"
      fi
      mv umsl.dir umsl
      testcc $? "moving umsl.dir to umsl"
    fi
    cd - 1>/dev/null 2>&1

    echo "umpl.dir renamed to umpl; umsl.dir renamed to umsl" >> $LOG

    echo "--------------------------------------------------------"
    echo " Step 4.2: Build Portable Nupdate                       "
    echo "--------------------------------------------------------"
    echo

    cd $UPDATEDIR/update$UPDATEVN
    echo "Creating portable nupdate version $UPDATEVN"
    echo

    export Ccmp COPTS
    if test "$UMMACHINE" = "CRAYMPP" -o "$UMMACHINE" = "CRAYPVP"; then
      make -f makefile.cr
      testcc $? "making portable nupdate"
    else
      make -f makefile.general
      testcc $? "making portable nupdate"
    fi
#    elif test "$UMMACHINE" = "HP"; then
#      make -f makefile.hp
#      testcc $? "making portable nupdate"
#    elif test "$UMMACHINE" = "DECALPHA"; then
#      make -f makefile.da
#      testcc $? "making portable nupdate"
#    elif test "$UMMACHINE" = "OTHER"; then
#      make -f makefile.other
#      testcc $? "making portable nupdate"
#    else
#      echo "Don't know how to make portable nupdate for this platform"
#      echo "Exiting script"
#      exit 1
#    fi
    cp nupdate mklib $UMDIR/bin
    echo "Portable nupdate executable is located in \$UMDIR/bin"  | \
      tee -a $LOG
    echo >> $LOG
    cd - 1>/dev/null 2>&1
  else

    cd $UMDIR/vn$VN/source
    if test -f umpl.file -a ! -f umpl; then
      if test -d umpl; then
        mv umpl umpl.dir
        testcc $? "moving umpl to umpl.dir"
      fi
      mv umpl.file umpl
      testcc $? "moving umpl.file to umpl"
    fi
    if test -f umsl.file -a ! -f umsl; then
      if test -d umsl; then
        mv umsl umsl.dir
        testcc $? "moving umsl to umsl.dir"
      fi
      mv umsl.file umsl
      testcc $? "moving umsl.file to umsl"
    fi
    cd - 1>/dev/null 2>&1

    echo "umpl.file renamed to umpl; umsl.file renamed to umsl" >> $LOG
  fi
fi

#=======================================================================

echo "Stage 5 - Set up Nupdate *Defs Variables" >> $LOG
echo "----------------------------------------" >> $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 5.1: Set up PROGDEFS                              "
echo "--------------------------------------------------------"
echo

PROGDEFS=null
PROGDEFS=$FC_LINK

if test "$FRL8" = "true"; then
  PROGDEFS="FRL8,$PROGDEFS"
fi

if test "$INTLL" = "true"; then
  PROGDEFS="INTLL,$PROGDEFS"
fi

if test "$MPP" = "true"; then
  PROGDEFS="MPP,$PROGDEFS"
fi

if test "$MPPRECON" = "true"; then
  PROGDEFS="MPPRECON,$PROGDEFS"
fi

if test "$BLDNOMPP" = "true"; then
  PROGDEFS="BLDNOMPP,$PROGDEFS"
fi

if test "$CRAY" = "true"; then
  PROGDEFS="CRAY,$PROGDEFS"
fi

# Ask BOB about CRI_OPEN
if test "$T3E" = "true"; then
  PROGDEFS="T3E,CRI_OPEN,$PROGDEFS"
fi

if test "$T3D" = "true"; then
  PROGDEFS="T3D,$PROGDEFS"
fi

if test "$FUJITSU" = "true"; then
  PROGDEFS="FUJITSU,$PROGDEFS"
fi

if test "$SGI" = "true"; then
  PROGDEFS="SGI,$PROGDEFS"
fi

if test "$SUN" = "true"; then
  PROGDEFS="SUN,$PROGDEFS"
fi

if test "$LINUX" = "true"; then
  PROGDEFS="LINUX,$PROGDEFS"
fi

if test "$VECTLIB" = "true"; then
  PROGDEFS="VECTLIB,$PROGDEFS"
fi

cat >> $CONFIG_TMP <<EOF
PROGDEFS=$PROGDEFS
EOF

echo "--------------------------------------------------------"
echo " Step 5.2: Set up SCRDEFS                               "
echo "--------------------------------------------------------"
echo

SCRDEFS=null
SCRDEFS=$UMMACHINE

if test "$UMMACHINE" = "METOCRAY"; then
  SCRDEFS="CRAYMPP,$SCRDEFS"
fi

if test "$VECTLIB" = "true"; then
  SCRDEFS="VECTLIB,$SCRDEFS"
fi

if test "$MPP" = "true"; then
  SCRDEFS="MPP,$SCRDEFS"
fi

if test "$T3E" = "true" -o "$T3D" = "true"; then
  SCRDEFS="CRAYF90,$SCRDEFS"
fi

cat >> $CONFIG_TMP <<EOF
SCRDEFS=$SCRDEFS
EOF

echo "Program nupdate *DEFS: " >> $LOG
echo "PROGDEFS=$PROGDEFS" >> $LOG
echo "Script nupdate *DEFS: " >> $LOG
echo "SCRDEFS=$SCRDEFS" >> $LOG
echo >> $LOG

#=======================================================================

echo "Stage 6 - File Creation" >> $LOG
echo "-----------------------" >> $LOG
echo >> $LOG

if test "$UMMACHINE" != "METOCRAY"; then

  echo "--------------------------------------------------------"
  echo " Step 6.1: Setvars File                                 "
  echo "--------------------------------------------------------"
  echo

  cat > $UM_HOME/setvars_$VN << EOF
# Pathnames (should be different for each user)
MY_UMHOME=$MY_UMHOME
TMPDIR=$UM_TMP
MY_OUTPUT=$MY_OUTPUT

# Pathnames (should remain unchanged)
UM_HOME=$UM_HOME
UMDIR=$UMDIR
UMTEST=$UMTEST

# Variables (may be altered for each user)
NPROC=\${NPROC:-$NPROC}

# Variables (should remain unchanged)
UMMACHINE=$UMMACHINE
BUILDHOST=$BUILDHOST
SCRDEFS=$SCRDEFS
PROGDEFS=$PROGDEFS
UM_AWK=$UM_AWK
UM_SED=$UM_SED
UM_GREP=$UM_GREP

# Paths
PATH=\$UMDIR/bin:\$PATH:.:\$UMDIR/vn$VN/utils
FPATH=\$UMDIR/vn$VN/scripts/functions:\$FPATH

# Exports
export MY_UMHOME TMPDIR MY_OUTPUT UM_HOME UMDIR UMTEST
export NPROC UMMACHINE BUILDHOST SCRDEFS PROGDEFS
export UM_AWK UM_SED UM_GREP
export PATH FPATH

# Create directories if they don't exist
[ ! -d \$MY_UMHOME ] && mkdir -p \$MY_UMHOME
[ ! -d \$TMPDIR ] && mkdir -p \$TMPDIR
[ ! -d \$MY_OUTPUT ] && mkdir -p \$MY_OUTPUT
EOF

  if test "$UMMACHINE" = "DECALPHA"
  then
    cat >> $UM_HOME/setvars_$VN << EOF

# DecAlpha specific
ulimit -s 131072
EOF
  fi

  echo "$UM_HOME/setvars_$VN created" | tee -a $LOG

  chmod +x $UM_HOME/setvars_$VN
  ln -sf $UM_HOME/setvars_$VN $UM_HOME/setvars 2>/dev/null
#  . $UM_HOME/setvars

fi

echo "--------------------------------------------------------"
echo " Step 6.2: Setglobalvars File                           "
echo "--------------------------------------------------------"
echo

if [ ! -d $UMDIR/vn$VN ]; then
  mkdir $UMDIR/vn$VN
fi
if [ ! -d $UMDIR/vn$VN/scripts ]; then
  mkdir $UMDIR/vn$VN/scripts
fi

cat > $UMDIR/vn$VN/scripts/setglobalvars << EOF
UMMACHINE=$UMMACHINE
UM_SECTOR_SIZE=$UM_SECTOR_SIZE
BUILDHOST=$BUILDHOST
NPROC=$NPROC
UM_PE_LABEL=$UM_PE_LABEL
SCRDEFS=$SCRDEFS
PROGDEFS=$PROGDEFS
FPATH=\$UMDIR/vn$VN/scripts/functions:\$FPATH
export UMMACHINE BUILDHOST NPROC SCRDEFS PROGDEFS UM_PE_LABEL FPATH
EOF

echo "$UMDIR/vn$VN/scripts/setglobalvars created" | tee -a $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 6.3: Config.cache File                            "
echo "--------------------------------------------------------"
echo

echo "OK to overwrite config.cache file? [y]"
check_tf y
if test "$ANSWER" = "true"; then
  cp $CONFIG_TMP $CONFIG
fi

fi # End of SKIP_QUESTIONS

. $UM_HOME/setvars

#=======================================================================

echo "Stage 7 - Model Unpacking" >> $LOG
echo "-------------------------" >> $LOG
echo >> $LOG

echo "--------------------------------------------------------"
echo " Step 7.1: Script Extraction                            "
echo "--------------------------------------------------------"
echo

echo "The following options have been set..."
sleep 2
more $CONFIG
rm -f $CONFIG_TMP
echo
echo "OK to go ahead and unpack the UM with these options? [y]"
check_tf y
if test "$ANSWER" != "true"; then
  echo "Program terminating without unpacking the UM" | tee -a $LOG
  exit 1
fi

if [ ! -d $UMDIR/vn$VN/scripts/Install ]; then
  mkdir $UMDIR/vn$VN/scripts/Install
fi
cd $UMDIR/vn$VN/scripts/Install
nupdate -p $UMDIR/vn$VN/source/umsl -q mkscripts -c mkscripts -a f
testcc $? "running nupdate to create mkscripts"

sed "s/ *$//" mkscripts.f > mkscripts
rm mkscripts.f
chmod 755 mkscripts

echo "Starting script extraction" | tee -a $LOG
echo | tee -a $LOG

./mkscripts >> $LOG
testcc $? "running mkscripts"

echo "Script extraction complete"
echo

echo "--------------------------------------------------------"
echo " Step 7.2: Create cross reference files                 "
echo "--------------------------------------------------------"
echo

. $UMDIR/vn$VN/scripts/setglobalvars >> $LOG

echo "Making obj_xref" >> $LOG
echo >> $LOG
$UMDIR/vn$VN/scripts/mkobjxref \
  $UMDIR/vn$VN/source/obj_xref_base \
  $UMDIR/vn$VN/source/obj_xref \
  $BUILDHOST >>$LOG
testcc $? "creating obj_xref"

echo >> $LOG

echo "Making exec_xref" >> $LOG
echo >> $LOG
$UMDIR/vn$VN/scripts/mkexecxref \
  $UMDIR/vn$VN/source/exec_xref_base \
  $UMDIR/vn$VN/source/exec_xref \
  $BUILDHOST >>$LOG
testcc $? "creating exec_xref"

echo "Cross reference file creation complete"
echo

echo "--------------------------------------------------------"
echo " Step 7.3: Create compile_vars file                     "
echo "--------------------------------------------------------"
echo

$UMDIR/vn$VN/scripts/mkcompvars \
  $UMDIR/vn$VN/source/compile_vars \
  $COM_SPECIFIC >>$LOG
testcc $? "creating compile_vars"

echo "Compile_vars file creation complete"
echo

echo "--------------------------------------------------------"
echo " Step 7.4: Tidy up                                      "
echo "--------------------------------------------------------"
echo

if test "$UMMACHINE" != "METOCRAY"; then
  echo "NOTE: Check the file $LOG"
  echo "      to make sure that UM unpacking has been successful."
  echo "      Remember to source the file $UM_HOME/setvars in order"
  echo "      to access the UM environment variables."
  echo "      Type:"
  echo "      . $UM_HOME/setvars"
  echo "      and add this to your logon profile"
fi

echo >> $LOG
echo "Model unpacking finished at `date`" | tee -a $LOG
*/
*/
*/
*PURGEDK compile_vars
*/
*DECK comp_specific
# Compile options for specific decks
*IF DEF,CRAYMPP
ADJCTL1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADJCTL1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVCTL1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVCTL1E  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVPGD1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVPGD1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVPGD1E  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVUGD1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVUGD1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
ADVUGD1E  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
AGFX3B    FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
ATMDYN1   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
CALCRS1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
CALCTS1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
CHGPHS3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
COFTHQ1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
COFTHQ1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
COFUV1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
COFUV1C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
CONV_CT1  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
CONVEC3A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
CONVEC3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
CPYFLD1B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
CRSFRZ3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
DDCALL3A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
DDCALL3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
DDRAUG3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
DETRAT3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
DIFCTL1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
DIFCTL1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
DIVDMP1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
DOWND3C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
DQSDTH3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
FILTUV1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
FLAGW3C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
GCONV_3A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
GREYK3B   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
HORINF1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LATENT3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LAYCN3C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LAYERD3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LSCLD1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LSPEVA2E  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LWCLD1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LWMAST1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LWPTSC1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LWPTSC1B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LWTRAN1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
LWTRAN1B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
MASUVW1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
MASUWT1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
PARCEL1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
PARCEL3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
PTHADJ1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
PTOUV1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
QSAT2B    FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
QTADV1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
QTADV1C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
RSCTW3B   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Opipeline1
SATCAL3C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SBKE3B    FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SCLAB3B   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SLHGDR3A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
SLVTPA3B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SLVTRP3B  FCOM_OPTIM=-Oscalar3 -Oaggress
SSCT3A    FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SWMAST1B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SWPTSC1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
SWTRAN1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
TCF3B     FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
THADV1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
THADV1E   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
THETLQ1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
THL2TH1   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
THADV1C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
THQDIF1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
THQDIF1B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
THQDIF1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
TRACAD1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
TRAVAD1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
TRSFC3B   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
TWCFRG3B  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
UVADJ1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVADJ1C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVADV1B   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVADV1C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVADV1E   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVDIF1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVDIF1C   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
UVTOP1A   FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
VCORIO1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
VERTVE1A  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress -Osplit2
VERTVE1C  FCOM_OPTIM=-Oscalar3 -Ounroll2 -Oaggress
*ENDIF
*/
*/
*/
*DECK mach_defaults
ANSWER=$1
CONFIG=$2

case $ANSWER in

  1) cat > $CONFIG << EOF
PLATFORM=1
UMMACHINE=METOCRAY
UM_SECTOR_SIZE=2048
BUILDHOST=T3E_f90
UM_HOME=
UMDIR=
UMTEST=
MY_UMHOME=
UM_TMP=
MY_OUTPUT=
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/bin/sed
UM_GREP=/bin/grep
NPROC=8
CCOM_CMD=cc
CCOM_OPTS=
CCOM_OPTIM=
FCOM_CMD=f90
FCOM_OPTS=
FCOM_OPTIM=-Oaggress -Oscalar3
LCOM_CMD=f90
LCOM_OPTS=-Wl"-Dpermok=yes;streams=on"
LCOM_PATH=-L. -L\$(UMDIR)/gcom/rel_1m1s5x2
LCOM_LIBS=-lgcom1m1s5x2_shmemnam -l_vect -lgrib
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
FC_LINK=C_UP
FRL8=true
INTLL=false
BIGEND=true
FRL_SIZE=64
ANSI_C=
USE_CRAY_NUPDATE=true
UPDATEVN=
UPDATEDIR=
MPP=true
BLDNOMPP=false
CRAY=true
T3E=true
T3D=false
FUJITSU=false
SGI=false
SUN=false
LINUX=false
VECTLIB=true
UM_PE_LABEL=HHIGHMEM
PROGDEFS=FRL8,MPP,MPPRECON,T3E,CRAY,CRI_OPEN,VECTLIB
SCRDEFS=CRAYF90,CRAYMPP,METOCRAY,MPP,VECTLIB
EOF
       ;;

    2)cat > $CONFIG << EOF
PLATFORM=2
UMMACHINE=CRAYMPP
UM_SECTOR_SIZE=2048
BUILDHOST=T3E_f90
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/bin/sed
UM_GREP=/bin/grep
NPROC=4
CCOM_CMD=cc
CCOM_OPTS=
CCOM_OPTIM=
FCOM_CMD=f90
FCOM_OPTS=
FCOM_OPTIM=-Oaggress -Oscalar3
LCOM_CMD=f90
LCOM_OPTS=-Wl"-Dpermok=yes;streams=on"
LCOM_PATH=-L. -L\$(UMDIR)/gcom/rel_1m1s5x5
LCOM_LIBS=-lgcom1m1s5x5_shmemnam
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
FC_LINK=C_UP
FRL8=true
INTLL=false
BIGEND=true
FRL_SIZE=64
ANSI_C=
USE_CRAY_NUPDATE=true
UPDATEVN=
UPDATEDIR=
MPP=true
BLDNOMPP=false
CRAY=true
T3E=true
T3D=false
FUJITSU=false
SGI=false
SUN=false
LINUX=false
VECTLIB=false
UM_PE_LABEL=
PROGDEFS=FRL8,MPP,MPPRECON,T3E,CRAY,CRI_OPEN
SCRDEFS=CRAYF90,CRAYMPP,MPP
EOF
       ;;

    3)cat > $CONFIG << EOF
PLATFORM=3
UMMACHINE=CRAYPVP
UM_SECTOR_SIZE=2048
BUILDHOST=CrPVPf77
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/bin/sed
UM_GREP=/bin/grep
NPROC=4
CCOM_CMD=cc
CCOM_OPTS=
CCOM_OPTIM=
FCOM_CMD=cf77
FCOM_OPTS=-eh
FCOM_OPTIM=-Oaggress
LCOM_CMD=segldr
LCOM_OPTS=
LCOM_PATH=
LCOM_LIBS=-lbnch -lmet  !!! Are these general libraries??
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
F_C_LINK=C_UP
FRL8=true
INTLL=false
BIGEND=true
FRL_SIZE=64
ANSI_C=
USE_CRAY_NUPDATE=true
UPDATEVN=
UPDATEDIR=
MPP=false
BLDNOMPP=true
CRAY=true
T3E=false
T3D=false
FUJITSU=false
SGI=false
SUN=false
LINUX=false
VECTLIB=false
UM_PE_LABEL=
PROGDEFS=FRL8,CRAY
SCRDEFS=CRAYPVP
EOF

       ;;
    4)cat > $CONFIG << EOF
PLATFORM=4
UMMACHINE=HP
UM_SECTOR_SIZE=2048
BUILDHOST=HP_f90
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/usr/bin/sed
UM_GREP=/usr/bin/grep
NPROC=1
CCOM_CMD=cc
CCOM_OPTS=
CCOM_OPTIM=
FCOM_CMD=f90
FCOM_OPTS=
FCOM_OPTIM=
LCOM_CMD=
LCOM_OPTS=f90
LCOM_PATH=
LCOM_LIBS=
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
F_C_LINK=C_LOW
FRL8=false
INTLL=false
BIGEND=true
FRL_SIZE=32
ANSI_C=
USE_CRAY_NUPDATE=false
UPDATEVN=0.4.9
UPDATEDIR=\$UMDIR/vn$VN/utils
MPP=false
BLDNOMPP=true
CRAY=false
T3E=false
T3D=false
FUJITSU=false
SGI=false
SUN=false
LINUX=false
VECTLIB=false
UM_PE_LABEL=
PROGDEFS=C_LOW
SCRDEFS=HP
EOF
       ;;
       5)cat > $CONFIG << EOF
PLATFORM=5
UMMACHINE=DECALPHA
UM_SECTOR_SIZE=2048
BUILDHOST=Dec_f90
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/usr/bin/sed
UM_GREP=/usr/bin/grep
NPROC=1
CCOM_CMD=cc
CCOM_OPTS=
CCOM_OPTIM=-O
FCOM_CMD=f90
FCOM_OPTS=-i8 -r8 -automatic -align dcommons
FCOM_OPTIM=-O
LCOM_CMD=f90
LCOM_OPTS=-warning_unresolved
LCOM_PATH=
LCOM_LIBS=
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
FC_LINK=C_LOW_U
FRL8=true
INTLL=false
BIGEND=false
FRL_SIZE=64
ANSI_C=-std1
USE_CRAY_NUPDATE=false
UPDATEVN=0.4.9
UPDATEDIR=\$UMDIR/vn$VN/utils
MPP=false
BLDNOMPP=true
CRAY=false
T3E=false
T3D=false
FUJITSU=false
SGI=false
SUN=false
LINUX=false
VECTLIB=false
UM_PE_LABEL=
PROGDEFS=C_LOW_U
SCRDEFS=DECALPHA
EOF
       ;;
       6)cat > $CONFIG << EOF
PLATFORM=6
UMMACHINE=SGI
UM_SECTOR_SIZE=2048
BUILDHOST=SGI_f90
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/sbin/sed
UM_GREP=/sbin/grep
NPROC=4
CCOM_CMD=cc
CCOM_OPTS=-ansi -64 -mips4 -r10000
CCOM_OPTIM=-O2
FCOM_CMD=f90
FCOM_OPTS=-default64
FCOM_OPTIM=-O2 -OPT:Olimit=0
LCOM_CMD=f90
LCOM_OPTS=-64 -Wl,-ignore_unresolved,-multigot
LCOM_PATH=-L. -L\$(UMDIR)/gcom/rel_1m1s5x5
LCOM_LIBS=-lfastm -lgcom1m1s5x5_mpi -lmpi
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
FC_LINK=C_LOW_U
FRL8=true
INTLL=false
BIGEND=true
FRL_SIZE=64
ANSI_C=-ansi
USE_CRAY_NUPDATE=false
UPDATEVN=0.4.9
UPDATEDIR=\$UMDIR/vn$VN/utils
MPP=true
BLDNOMPP=false
CRAY=false
T3E=false
T3D=false
FUJITSU=false
SGI=true
SUN=false
LINUX=false
VECTLIB=false
UM_PE_LABEL=
PROGDEFS=C_LOW_U,FRL8,MPP,MPPRECON,SGI
SCRDEFS=MPP,SGI
EOF
       ;;
       7)cat > $CONFIG << EOF
PLATFORM=7
UMMACHINE=LINUX
UM_SECTOR_SIZE=2048
BUILDHOST=LUX_f90
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=/usr/bin/awk
UM_SED=/usr/bin/sed
UM_GREP=/usr/bin/grep
NPROC=1
CCOM_CMD=gcc
CCOM_OPTS=-ansi
CCOM_OPTIM=
FCOM_CMD=f90
FCOM_OPTS=-X9 -f s -Ccd4d8
FCOM_OPTIM=-Kfast
LCOM_CMD=f90
LCOM_OPTS=-noinhibit-exec -Bstatic -Wl,-warn-once
LCOM_PATH=
LCOM_LIBS=
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
FC_LINK=C_LOW_U
FRL8=true
INTLL=true
BIGEND=false
FRL_SIZE=64
ANSI_C=-ansi
USE_CRAY_NUPDATE=false
UPDATEVN=0.4.9
UPDATEDIR=\$UMDIR/vn$VN/utils
MPP=false
BLDNOMPP=true
CRAY=false
T3E=false
T3D=false
FUJITSU=false
SGI=false
SUN=false
LINUX=true
VECTLIB=false
UM_PE_LABEL=
PROGDEFS=C_LOW_U,FRL8,INTLL,LINUX
SCRDEFS=
EOF
       ;;
   8)cat > $CONFIG << EOF
PLATFORM=8
UMMACHINE=OTHER
UM_SECTOR_SIZE=2048
BUILDHOST=OTHER
UM_HOME=$HOME
UMDIR=\$UM_HOME/um
UMTEST=\$UM_HOME/umtest
MY_UMHOME=\$HOME
UM_TMP=\$MY_UMHOME/tmp
MY_OUTPUT=\$MY_UMHOME/umui_out
SCRMODS=
UM_AWK=
UM_SED=
UM_GREP=
NPROC=1
CCOM_CMD=
CCOM_OPTS=
CCOM_OPTIM=
FCOM_CMD=
FCOM_OPTS=
FCOM_OPTIM=
LCOM_CMD=
LCOM_OPTS=
LCOM_PATH=
LCOM_LIBS=
COM_SPECIFIC=\$UMDIR/vn$VN/source/comp_specific
F_C_LINK=null
FRL8=null
INTLL=null
BIGEND=null
FRL_SIZE=null
ANSI_C=
USE_CRAY_NUPDATE=false
UPDATEVN=0.4.9
UPDATEDIR=\$UMDIR/vn$VN/utils
MPP=
BLDNOMPP=
CRAY=
T3E=
T3D=
FUJITSU=
SGI=
SUN=
LINUX=
VECTLIB=
UM_PE_LABEL=
PROGDEFS=
SCRDEFS=OTHER
EOF
       ;;
esac
*/
*/
*/
*DECK mkcompvars
if test $# -eq 2
then
  COMPVARS=$1
  COMPSPEC=$2
else
  if [ -z "$UMDIR" ] || [ -z "$VN" ]
  then
    echo "ERROR: UMDIR or VN not defined"
    exit 1
  fi
  COMPVARS=${COMPVARS:-$UMDIR/vn$VN/source/compile_vars}
  COMPSPEC=${COMPSPEC:-$UMDIR/vn$VN/source/comp_specific}
fi

cat > $COMPVARS <<EOF
# Default C compiler options
@define  CCOM_CMD=$CCOM_CMD
@ccom    CCOM_OPTS=$CCOM_OPTS
@ccom    CCOM_OPTIM=$CCOM_OPTIM

# Default fortran compiler options
@define  FCOM_CMD=$FCOM_CMD
@fort    FCOM_OPTS=$FCOM_OPTS
@fort    FCOM_OPTIM=$FCOM_OPTIM

# Default load options
@define  LCOM_CMD=$LCOM_CMD
@load    LCOM_OPTS=$LCOM_OPTS
@load    LCOM_PATH=$LCOM_PATH
@load    LCOM_LIBS=$LCOM_LIBS

EOF

cat $COMPSPEC >> $COMPVARS
*/
*/
*/
*DECLARE fnnewcom
*D fnnewcom.109
    elif [[ "$line" = *"LCOM_CMD" ]] || [[ "$line" = @load* ]]
*/
*/
*/
*DECLARE load_parse
*D load_parse.5
#    LCOM_CMD          Name of loader being used
*D load_parse.13
#    LCOM_OPTS         Complete line of options to pass into compiler
*D load_parse.19
  if test $LCOM_CMD = 'cld'
*D load_parse.65,load_parse.67
    LCOM_OPTS="$CLD_LIBS $CLD_PATH $CLD_OPTS"
    export LCOM_OPTS
    echo LCOM_OPTS are "$LCOM_OPTS"
*/
*/
*/
*DECLARE fnlistopt
*D fnlistopt.72
  type=$3 # FCOM|CCOM|LCOM
*D fnlistopt.76
    'LCOM') istr=@load ;;
*D fnlistopt.79
echo "ERROR: unknown arg \"$type\". Try FCOM, LCOM or CCOM." 1>&2
*/
*/
*/
*DECLARE qsconf
*D qsconf.479
line=`fnlistopt "$COMPVARS" "" LCOM`
*/
*/
*/
*DECLARE qsmncompile
*D GSH1U403.221
line=`fnlistopt "$UCOMPVARS.tmp" "" LCOM`
*/
*/
*/
*PURGEDK comp_bigend
*PURGEDK comp_lexcon
*PURGEDK comp_passm
*PURGEDK convert_data
