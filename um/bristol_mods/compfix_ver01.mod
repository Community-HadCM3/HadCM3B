*/
*/   These are fixes needed to make the code more robust
*/   to different compilers
*/
*ID COMP_FIXES
*DECLARE LSQLS2
*D LSQLS2.230
       IF (ERM) WRITE (6,1140)
     : 'WARNING. IRANK HAS BEEN SET TO',IRANK,'  BUT (',eps1,
     : ') RANK IS ',ii,'.  IRANK IS NOW TAKEN AS ',ii,'.'
*D LSQLS2.574,575
 1140 FORMAT (a,I4,a,1PE10.3,a,I4,a,I4,a)
*ID GFORTRAN
*/ needed for compilation with gfortran
*/ first in rdlsm1a.f
*DECLARE RDLSM1A
*D GBC5F404.216
          write(6,*) 'Insufficient Space for Land Sea Mask'
          call abort()
*/ The issue in solang1a.f is introduced by fixsolang.mod
*/ in u_model1a.f
*DECLARE U_MODEL1
*/ remove declarations for sleep and isleep
*D GDR3F405.50,51
*/ remove an argument from call to flush subroutine
*D GDR3F405.209
          call flush (190)
*D GDR3F405.278
          call flush (191)
*/ replace sleep function with a call to intrinsic subroutine
*D GDR3F405.386
                 call sleep(um_lbc_wait)
*D GDR3F405.465
                 call sleep(um_lbc_wait)
*D GDR3F405.570
                 call sleep(um_lbc_wait)
*DECLARE DUMMYVEG
*D DUMMYVEG.36
      CALL ABORT()
*DECLARE TIMER1A
*D GIE1F304.74
         CPUSTART=SECOND()
*DECLARE FIELDOP1
*D FIELDOP1.153
        call abort()
*D FIELDOP1.177
        call abort()
*D FIELDOP1.197
        call abort()
*D FIELDOP1.237
        call abort()
