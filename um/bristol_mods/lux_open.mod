*ID OPENMOD
*/
*/ Forces files to be replaced when they are opened for writing
*/ to try and sort out nasty overwriting-type problem under Linux
*/
*DECLARE DUMPCTL1
*D GKR1F404.82
                OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GKR1F404.151
                OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GKR1F404.161
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GKR1F404.213
            OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GLW2F402.34
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GLW2F402.39
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*/
*DECLARE JOBCTL1
*D GLW2F403.11
                OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GLW2F403.14
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GLW2F403.20
                OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GLW2F403.23
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*/
*DECLARE MEANCTL1
*D GKR1F404.319
                OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GKR1F404.329
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GKR1F404.338
                OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GKR1F404.348
              OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*/
*DECLARE PPCTL2
*D GBCCF404.39
                       open(8, file=filename,status='replace')
*D GBCCF404.42
                     open(8, file=filename,status='replace')
*D GBCCF404.47
                     open(8, file=filename,status='replace')
*D GBCCF404.50
                   open(8, file=filename,status='replace')
*D GBCCF404.55
                     open(8, file=filename,status='replace')
*D GBCCF404.58
                   open(8, file=filename,status='replace')
*D GBCCF404.63
                     open(8, file=filename,status='replace')
*D GBCCF404.66
                   open(8, file=filename,status='replace')
*D GBCCF404.71
                       open(8, file=filename,status='replace')
*D GBCCF404.74
                     open(8, file=filename,status='replace')
*D GBCCF404.79
                   open(8, file=filename,status='replace')
*D GBCCF404.82
                 open(8, file=filename,status='replace')
*D GBCCF404.87
               open(8, file=filename,status='replace')
*D GBCCF404.90
             open(8, file=filename,status='replace')
*/
*DECLARE UMSHELL1
*D GLW2F402.102
        OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*D GLW2F402.108
      OPEN(8,FILE=FILENAME,STATUS='REPLACE')
*/
*DECLARE TEMPHIS1
*D PXNAMLST.20
     & DELIM='APOSTROPHE',STATUS='REPLACE')
*/
*DECLARE WRITHIS1
*D PXNAMLST.23
     & DELIM='APOSTROPHE',STATUS='REPLACE')
*D PXNAMLST.25
     & DELIM='APOSTROPHE',STATUS='REPLACE')
*DECLARE WRITRSU1
*D PXNAMLST.27
     & DELIM='APOSTROPHE',STATUS='REPLACE')
