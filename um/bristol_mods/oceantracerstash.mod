*/ If you've got extra tracers in the ocean, STASH in 4.5 apparently
*/ assumes that you'll have ALL the extra tracers up to and including
*/ the one you want. e.g, you want to use  CFC11 (stash 111), STASH won't
*/ play ball unless you've got all of stash 103-110 in the model too.
*/ The rest of the UM is more sensible, and doesn't require all the
*/ intermediate tracers. This mod fixes STASH so it behaves in line with
*/ the wider model
*/ r.s.smith@reading.ac.uk 28-01-13
*/
*DECLARE STOCGT1
*B STOCGT1.76
      INTEGER cox_tracer
*D OSI0F402.159
            IF (STNO.eq.101) cox_tracer=1
            IF (STNO.eq.102) cox_tracer=2
            IF (STNO.gt.102) then
              cox_tracer=2
              DO i=103,120
                IF (SI(i,0,im_index).GT.1) cox_tracer=cox_tracer+1
                IF (i.eq.STNO) exit
              END DO
            ENDIF
            PT = JOC_TRACER(cox_tracer,2)
