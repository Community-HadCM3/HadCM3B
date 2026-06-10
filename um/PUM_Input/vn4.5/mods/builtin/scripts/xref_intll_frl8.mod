*ID PXXREF
*/
*/ Mods for the ??_xref_base file to allow changes to some of the
*/ script DEFS for machines which have predefined values set.
*/ Includes new DEFs INTLL & SUN
*/
*DECLARE exec_xref_base
*D exec_xref_base.16,GAV1U405.102
MACHINE @buildhost@
MACHINE DEFS   CRAY<@cray@> CRI_OPEN<@cri_open@> MPP<@mpp@> T3E<@t3e@>
MACHINE DEFS   FUJITSU<@fujitsu@> SGI<@sgi@> SUN<@sun@> LINUX<@linux@>
MACHINE DEFS   C_LOW<@c_low@> C_LOW_U<@c_low_u@> FRL8<@frl8@>
MACHINE DEFS   INTLL<@intll@> VECTLIB<@vectlib@>
*D exec_xref_base.31
qxrecon_dump DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,VECTLIB
qxrecon_dump DEFS  @host@   FUJITSU,SGI,SUN,LINUX,INTLL
*D exec_xref_base.64
bcreconf     DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,VECTLIB,INTLL
*D exec_xref_base.106
convpp       DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D exec_xref_base.118
cumf         DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D UZG1U405.5
fluxproc     DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D UZG1U405.29
fpanctim     DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U
*D exec_xref_base.129
makebc       DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,VECTLIB
makebc       DEFS  @host@   FUJITSU,SGI,SUN,LINUX,INTLL
*D exec_xref_base.145
pptoanc      DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D exec_xref_base.159
pumf         DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D exec_xref_base.171
qxmerge      DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D exec_xref_base.186
fieldop      DEFS  @host@   CRAY,FRL8,T3E,C_LOW,C_LOW_U,INTLL
*D exec_xref_base.190
fieldop      DECKS ALL      OLBCSZ1,P21BIT1A,PP2GRIBA,PRIFLD1A,PRLFLD1A
*D exec_xref_base.222
qxcombine    DEFS  @host@   CRAY,FRL8,C_LOW_U,C_LOW,INTLL
*D exec_xref_base.229
qxhistreport DEFS  @host@   CRAY,FRL8,C_LOW_U,C_LOW,INTLL
*D exec_xref_base.236
qxhistreset  DEFS  @host@   CRAY,FRL8,C_LOW_U,C_LOW,INTLL
*D exec_xref_base.243
qxpickup     DEFS  @host@   CRAY,FRL8,C_LOW_U,C_LOW,INTLL
*D exec_xref_base.250
qxsetup      DEFS  @host@   CRAY,FRL8,C_LOW_U,C_LOW,INTLL
*/
*/-------------------
*DECLARE mkexecxref
*I GAV1U405.119
vectlib=`findstr VECTLIB "$PROGDEFS"`
fujitsu=`findstr FUJITSU "$PROGDEFS"`
sgi=`findstr SGI "$PROGDEFS"`
sun=`findstr SUN "$PROGDEFS"`
linux=`findstr LINUX "$PROGDEFS"`
intll=`findstr INTLL "$PROGDEFS"`
mppx=`findstr BLDNOMPP "$PROGDEFS"`
if [ "$mppx" = "Y" -a "$mpp" = "Y" ]
then
  mpp="Y:N"
fi
*D GAV1U405.124
    -e "s/@t3e@/$t3e/g" -e "s/@vectlib@/$vectlib/g" \
    -e "s/@fujitsu@/$fujitsu/g" -e "s/@sgi@/$sgi/g" \
    -e "s/@sun@/$sun/g" -e "s/@linux@/$linux/g" \
    -e "s/@intll@/$intll/g" -e "s/@buildhost@/$BUILDHOST/g" \
    $XREFIN  > $XREFMID
*D mkexecxref.119
mccomb=`$UM_AWK "/^MACHINE .*DEFS .*<*>/"'{for (i=3; i<=NF; i++)
*/
*/-------------------
*DECLARE obj_xref_base
*D GWR4U405.26
DEF_SWITCHES           Pa:FUJITSU   Pb:VECTLIB  Pc:SGI
DEF_SWITCHES           Pd:SUN       Pe:LINUX    Pf:INTLL
DEF_SWITCHES           Pg:PREC64
*D obj_xref_base.67,obj_xref_base.68
COMPILE HP_f90      n<Y> d<N> a<N>
COMPILE Dec_f90     n<Y> d<N> a<N>
COMPILE SGI_f90     n<Y> d<N> a<N>
COMPILE LUX_f90     n<Y> d<N> a<N>
*D GWR4U405.27,GAV1U405.78
MACHINE @buildhost@
MACHINE DEFS   G1<@g1@> Gn<@gn@> Gp<@gp@>
MACHINE DEFS   P1<@p1@> P2<@p2@> P4<@p4@> P7<@p7@>
MACHINE DEFS   Pa<@pa@> Pb<@pb@> Pc<@pc@> Pd<@pd@>
MACHINE DEFS   Pe<@pe@> Pf<@pf@> Pg<@pg@>
*D GWR4U405.35
A01_3A DEFSM          Gp P4
*D GWR4U405.39
A02_3A DEFSM          Gp P4
*I obj_xref_base.588
A12_1B BUILD @host@   G0
*D GWR4U405.226
A70_1A DEFSM          Gp Pa P4
*D GWR4U405.236
A70_1B DEFSM          Gp P4
*I obj_xref_base.887
C80_1A BUILD @host@   Gw
C80_1A BUILD @host@   G3Gw
*D obj_xref_base.1045
C95_2A DEFSM          G1 Gn P1 P2 P4 P7 Pf
*D obj_xref_base.1065,obj_xref_base.1067
*IF DEF,HP,OR,DEF,DECALPHA,OR,DEF,SGI,OR,DEF,LINUX,OR,DEF,OTHER
C96_1A BUILD @host@   A1GrGw
C96_1A BUILD @host@   A1G3GrGw
C96_1A BUILD @host@   A1G3GrGwO1
C96_1A BUILD @host@   GrGwO1
C96_1A BUILD @host@   G3GrGwO1
*ELSE
C96_1A BUILD @host@   A1Gr
C96_1A BUILD @host@   A1G3Gr
C96_1A BUILD @host@   A1G3GrO1
C96_1A BUILD @host@   GrO1
C96_1A BUILD @host@   G3GrO1
*ENDIF
*D GWR4U405.332
C97_1A DEFSM          G1 Gn Gp Pa Pc Pd Pe
*D GWR4U405.335
C97_3A DEFSM          G1 Gn Gp Pa Pc Pd Pe
*/
*/-------------------
*DECLARE mkobjxref
*I GAV1U405.94
pb=`findstr VECTLIB "$PROGDEFS"`
pc=`findstr SGI "$PROGDEFS"`
pd=`findstr SUN "$PROGDEFS"`
pe=`findstr LINUX "$PROGDEFS"`
pf=`findstr INTLL "$PROGDEFS"`
g1x=`findstr BLDNOMPP "$PROGDEFS"`
if [ "$g1x" = "Y" -a "$g1" = "Y" ]
then
  g1="Y:N"
fi
*D GAV1U405.98
    -e "s/@gp@/$gp/g" -e "s/@pa@/$pa/g" -e "s/@pb@/$pb/g" \
    -e "s/@pc@/$pc/g" -e "s/@pd@/$pd/g" -e "s/@pe@/$pe/g" \
    -e "s/@pf@/$pf/g" -e "s/@pg@/$pg/g" \
    -e "s/@buildhost@/$BUILDHOST/g" $XREFMID  > $XREFTMP
*D mkobjxref.399
mccomb=`$UM_AWK "/^MACHINE .*DEFS .*<*>/"'{for (i=3; i<=NF; i++)
*I mkobjxref.546
*IF DEF,HP
  split -l 99 $SEDSCRIPT$i $SEDSCRIPT$i
  rm $SEDSCRIPT$i
  for sedfile in `ls $SEDSCRIPT$i*`
  do
    $UM_SED -f $sedfile < $XREFMID > $XREFTMP
    mv $XREFTMP $XREFMID
    rm $sedfile
  done
*ELSE
*I mkobjxref.548
*ENDIF
