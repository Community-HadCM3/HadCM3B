*/ This modset is a combination of other modsets related to linux
*/ file-handling, but edited so that the use of the control file
*/ (unit 8) will work.
*/
*/ This is needed in conjunction with the use-pum-qsserver script mod
*/ and the qsserver.pl script.
*/
*/ DO NOT ALSO INCLUDE lux_open.mod OR linuxf_mpp.mod IF USING THIS MOD
*/ Most of their content is included below, but some bits are chopped out.
*/
*/ Alan Iwi  9/7/03
*/
*/=======================================================================
*/
*/ First of all, the linuxf_mpp mod, but without the bit which suppresses
*/ the opening of unit 8.
*/
*/=======================================================================
*ID BLKMOD2
*DECLARE BLKDATA
*I BLKMOD.1
*CALL DECOMPTP
*ID GCB3F404
*/ AV - one of Bob's mods for SGI. MPI must be initialised before
*/      opening any files. On the T3E, this doesn't matter.
*/
*DC UMSHELL1
*D GBC0F403.9
      integer sect_err, rnl_err
      integer (kind=4) um_rnl_skip
*D GPB0F305.5,GPB0F305.15
*D GRR2F305.293,GRR2F305.297

*I GPB0F305.163

!   Open file for UNIT 5 before initialisation of model. All runtime
!   control variables subsequently read in from UNIT 5 by namelist.
      CALL GET_FILE(5,FILENAME,80,ICODE)
      OPEN(5,FILE=FILENAME,IOSTAT=ISTATUS)
      IF(ISTATUS.NE.0) THEN
        ICODE=500
        WRITE(6,*) ' ERROR OPENING FILE ON UNIT 5'
        WRITE(6,*) ' FILENAME =',FILENAME
        WRITE(6,*) ' IOSTAT =',ISTATUS
        GOTO 999
      END IF

CL------------------------------------------------------------------
CL 0.1 Get submodel/internal model components of model run.
CL
      ICODE=0
      CALL UM_Submodel_Init(ICODE)
*/=======================================================================
*/
*/ Now the lux_open.mod supplied with the portable UM, but
*/ without the bits which relate to the reopening of unit 8
*/ (the server comms pipe)
*/
*/=======================================================================
*ID OPENMOD
*/
*/ Forces files to be replaced when they are opened for writing
*/ to try and sort out nasty overwriting-type problem under Linux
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
*D PXNAMLST.27
     & DELIM='APOSTROPHE',STATUS='REPLACE')
*/=======================================================================
*/
*/ And finally some bits to flush unit 8 after writes, even on non-T3E,
*/ rather than closing/opening the file.
*/
*/=======================================================================
*ID FLUSH8
*DECLARE DUMPCTL1
*D GKR1F404.81,GKR1F404.82
                call flush(8)
*D GKR1F404.150,GKR1F404.151
                call flush(8)
*D GKR1F404.159
                  call flush(8)
*D GKR1F404.161
*D GJC0F405.15,GKR1F404.213
      call flush(8)
*D GLW2F402.33,GLW2F402.34
              call flush(8)
*D GLW2F402.38,GLW2F402.39
              call flush(8)
*DECLARE JOBCTL1
*D GLW2F403.10,GLW2F403.11
                call flush(8)
*D JOBCTL1.66,GLW2F403.14
              call flush(8)
*D GLW2F403.19,GLW2F403.20
                call flush(8)
*D JOBCTL1.73,GLW2F403.23
              call flush(8)
*DECLARE MEANCTL1
*D GKR1F404.317
                  call flush(8)
*D GKR1F404.319
*D GKR1F404.327
                call flush(8)
*D GKR1F404.329
*D GKR1F404.336
                  call flush(8)
*D GKR1F404.338
*D GKR1F404.346
                call flush(8)
*D GKR1F404.348
*DECLARE PPCTL2
*D GBCCF404.38,GBCCF404.39
                       call flush(8)
*D GBCCF404.41,GBCCF404.42
                     call flush(8)
*D GBCCF404.46,GBCCF404.47
                     call flush(8)
*D GBCCF404.49,GBCCF404.50
                   call flush(8)
*D GBCCF404.54,GBCCF404.55
                     call flush(8)
*D GBCCF404.57,GBCCF404.58
                   call flush(8)
*D GBCCF404.62,GBCCF404.63
                     call flush(8)
*D GBCCF404.65,GBCCF404.66
                   call flush(8)
*D GBCCF404.70,GBCCF404.71
                       call flush(8)
*D GBCCF404.73,GBCCF404.74
                     call flush(8)
*D GBCCF404.78,GBCCF404.79
                   call flush(8)
*D GBCCF404.81,GBCCF404.82
                 call flush(8)
*D GBCCF404.86,GBCCF404.87
               call flush(8)
*D GBCCF404.89,GBCCF404.90
             call flush(8)
*DECLARE UMSHELL1
*I GLW2F402.103
        call flush(8)
*I GLW2F402.109
        call flush(8)
*DECLARE MEANDIA2
*I PXMEAND.5
                CALL FLUSH(NFTPIPE)
*I PXMEAND.7
                CALL FLUSH(NFTPIPE)
*I PXMEAND.10
                CALL FLUSH(NFTPIPE)
*I PXMEAND.16
                CALL FLUSH(NFTPIPE)
*I MEANDIA2.478
                CALL FLUSH(NFTPIPE)
*I GLW6F403.5
                CALL FLUSH(NFTPIPE)
*I MEANDIA2.480
                CALL FLUSH(NFTPIPE)
*/=======================================================================
