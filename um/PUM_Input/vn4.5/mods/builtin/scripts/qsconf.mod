*ID PXQSCONF
*/
*/ Remove files which aren't required for each model section
*/
*DECLARE qsconf
*I qsconf.966
#       Create a list of what C decks are used in this section
#       from all those taken from the obj_xref file (which
#       have had *C added) and new decks added in mods.  Decks not in
#       this list must have been extracted by nupdate from comdeck
#       modifications and so are not required here.
#       These deck files are removed from the compile directory so
#       they do not cause compile failures.

        requiredfiles=`$UM_GREP -E '^\*C |^\*DECK' $NUPTMPC.$sect |\
 tr -s "," "\012" | $UM_SED 's/^\*C //g' | $UM_SED 's/^\*DECK//g' |\
 tr -s "\012" ":"`

        for file in `ls`
        do
          if [[ "$requiredfiles" != *"$file"* ]]
          then
            rm -f $file
          fi
        done

*I qsconf.1016
#       Create a list of what Fortran are used in this section
#       from all those taken from the obj_xref file (which
#       have had *C added) and new decks added in mods.  Decks not in
#       this list must have been extracted by nupdate from comdeck
#       modifications and so are not required here.
#       These deck files are removed from the compile directory so
#       they do not cause compile failures.

        requiredfiles=`$UM_GREP -E '^\*C |^\*DECK' $NUPTMP.$sect |\
 tr -s "," "\012" | $UM_SED 's/^\*C //g' | $UM_SED 's/^\*DECK//g' |\
 tr -s "\012" ":"`

        for file in `ls`
        do
          if [[ "$requiredfiles" != *"$file"* ]]
          then
            rm -f $file
          fi
        done

