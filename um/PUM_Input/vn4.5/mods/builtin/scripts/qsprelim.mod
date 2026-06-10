*ID PXQSPREL
*DECLARE qsprelim
*I GBX1U404.4
#LL  15/03/99  Control use of setlabel on reconfiguration by use of
#LL            UM_PE_LABEL (T3E only)
#LL                                                        P.Burton
*D GLW2U404.28,29
*IF DEF,MPP
      if [[ "$UM_PE_LABEL" != "" ]]
      then
        setlabel -l $UM_PE_LABEL \
          $URECONDIR/exec_build/qxrecon_dump_dir/qxrecon_dump
      fi
*ENDIF
*D qsprelim.486
    echo "qsprelim:  %RECONA% Atmosphere reconfiguration step" >>$OUTPUT
*D qsprelim.508
   echo "qsprelim:  %RECONO% Ocean reconfiguration step" >>$OUTPUT
*/
*/
*/
*DECLARE makefile_exec_in
*I makefile_exec_in.34
# PE label
UM_PE_LABEL = @um_pe_label@

*D GKR3U405.98,GKR3U405.104
*IF DEF,MPP
	if [[ $(BINARY) = "qxrecon_dump" ]] || \
	   [[ $(BINARY) = "makebc" ]] ; then \
	  if [[ "$(UM_PE_LABEL)" != "" ]] ; then \
	    setlabel -l $(UM_PE_LABEL) $(OUTDIR)/$(BINARY) ; \
	  fi ; \
	fi
*ENDIF
*/
*/
*/
*DECLARE qsconf
*I qsconf.720
    echo "s^@um_pe_label@^$UM_PE_LABEL^g"       >> $SEDSCRIPT1
*/
*/
*/
*DECLARE qsoasis
*D qsoasis.141
      if [[ "$(UM_PE_LABEL)" != "" ]]
      then
        setlabel -l $UM_PE_LABEL $OASISRUNDIR/OASISEXEC
      fi
*/
*/
*/
*DECLARE qsmain
*I GLW2U404.21
#LL    4.4PUM 15.03.99 Define UM_PE_LABEL for Met. Office T3E
#LL                                                      P.Burton
*I GEX4U402.14
*IF DEF,MPP
*IF DEF,METOCRAY
# If UM_PE_LABEL hasn't been set, use the default value of
# HHIGHMEM (causing the reconfiguration to be run on a high
# memory PE)
UM_PE_LABEL=${UM_PE_LABEL:-HHIGHMEM}
*ELSE
# The default value of UM_PE_LABEL is "" (ie. unset) - but
# this can be overriden by defining it in a higher script (or in
# a .profile etc). Alternatively, the default value can be
# set in the line below.
# (UM_PE_LABEL gives the label name, used with the setlabel command,
#  given to the reconfiguration executable. On the T3E the
#  reconfiguration may have to be run on a >128Mb PE in order to
#  execute)
UM_PE_LABEL=${UM_PE_LABEL:-}
*ENDIF
*ENDIF
