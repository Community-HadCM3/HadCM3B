*ID PXQSCON2
*/
*/ Removes zero length files which are not allowed on the Alpha
*/
*DECLARE qsconf
*I qsconf.564
*IF DEF,DECALPHA,OR,DEF,HP,OR,DEF,LINUX
        emptyfiles=`find . -size 0 -print`
        if [[ "$emptyfiles" != "" ]]
        then
          echo "WARNING: Removing files of zero length"
          echo "$emptyfiles"
          echo $emptyfiles | xargs rm -f
        fi
*ENDIF
*I qsconf.609
*IF DEF,DECALPHA,OR,DEF,HP,OR,DEF,LINUX
        emptyfiles=`find . -size 0 -print`
        if [[ "$emptyfiles" != "" ]]
        then
          echo "WARNING: Removing files of zero length"
          echo "$emptyfiles"
          echo $emptyfiles | xargs rm -f
        fi
*ENDIF
*I qsconf.967
*IF DEF,DECALPHA,OR,DEF,HP,OR,DEF,LINUX
          emptyfiles=`find . -size 0 -print`
          if [[ "$emptyfiles" != "" ]]
          then
            echo "WARNING: Removing files of zero length"
            echo "$emptyfiles"
            echo $emptyfiles | xargs rm -f
          fi
*ENDIF
*I qsconf.1017
*IF DEF,DECALPHA,OR,DEF,HP,OR,DEF,LINUX
          emptyfiles=`find . -size 0 -print`
          if [[ "$emptyfiles" != "" ]]
          then
            echo "WARNING: Removing files of zero length"
            echo "$emptyfiles"
            echo $emptyfiles | xargs rm -f
          fi
*ENDIF
