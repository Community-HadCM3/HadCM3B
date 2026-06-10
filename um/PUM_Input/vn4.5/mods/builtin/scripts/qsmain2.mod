*ID PXQSMN2
*/
*/ Remove zero length files and nupdate log files
*/
*DECLARE qsmain
*I gex3u405.7
# Remove log files and zero length files
    rm -f *.log
    find . -size 0 -print | xargs rm -f
*I gex3u405.14
# Remove log files and zero length files
      rm -f *.log
      find . -size 0 -print | xargs rm -f
