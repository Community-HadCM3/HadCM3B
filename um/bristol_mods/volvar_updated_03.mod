*ID VOLCANIC
*/
*/  This update is modified from several previous versions. This
*/  latest version merged modsets and tried to make it more general
*/  Also restructured the aod file so that it is more readable.
*/  The following comments were in the original updates.
*/    Paul Valdes July 2023
*/
*/  CROWL08 is a modset for 4.5 to put in the data from Tom Crowleys
*/    2008 reconstruction of stratospheric volcanic aerosol optical
*/    depth at .55 microns.  It is based on Satoetal (and so is
*/    11+ year old code)
*/  There is some discussion on http://www_hc/~hadeb/fcgmenu.html & I
*/    wrote a brief report on natural forcings of climate 12/97.   WJI
*/
*/   This version reads in processed Holocene AOD from Matthew Toohey
*/     and Matthew Sigl for the period 7000 BCE to 1900 CE.
*/    Peter Hopcroft February 2020.
*/
*COMDECK VOLC
      INTEGER NVOLYEARS,NVOLYEARS_MAX,NVOLC_OFF
      PARAMETER(NVOLYEARS_MAX=10000)
      INTEGER VOLCTS(4,12,NVOLYEARS_MAX)
      INTEGER IYEAR_VOLC(NVOLYEARS_MAX)
      COMMON/VOLC/VOLCTS,IYEAR_VOLC,NVOLYEARS,NVOLC_OFF
*DECLARE READLSA1
*I READLSA1.30
*CALL VOLC
      CHARACTER*256 FILEVOLC
      LOGICAL LEXIST_VOLC
      INTEGER KVC,JVC,JVCR,IVC
*I AJX3F405.151
     & , FILEVOLC,NVOLC_OFF
*I READLSA1.130
      NVOLC_OFF=0
      FILEVOLC='volcanic.dat'
c
*I READLSA1.144
      INQUIRE(FILE=TRIM(FILEVOLC),EXIST=LEXIST_VOLC)
      IF (.NOT.LEXIST_VOLC) THEN
         WRITE(6,*)' VOLCANIC FILE NOT EXIST '//TRIM(FILEVOLC)
         STOP 1
      END IF
C
C 10000 * stratospheric volcanic aerosol optical depth at .55
C microns for the 4 quarters of the world.
C units are 10^-4 * aerosol
C Computed by converting Crowley AOD by  multiplying by 1E4
C Values of zero are set to 1 to avoid problems radn. scheme
C Data is in 4 EQUAL-AREA bands from
C 90S-30S, 30S-eq, eq-30N and 30N-90N
C
      WRITE(6,*)' Opening volcanic file '//TRIM(FILEVOLC)
      OPEN(1191,FILE=TRIM(FILEVOLC),FORM='FORMATTED',STATUS='OLD')
      DO KVC=1,NVOLYEARS_MAX
         DO JVC=1,12
            READ(1191,*,END=1191)IYEAR_VOLC(KVC),JVCR,
     &           (VOLCTS(IVC,JVC,KVC),IVC=1,4)
            IF (JVCR.NE.JVC) THEN
               write(6,*)' Error volcanic file. Months mismatched'
               write(6,*)KVC,IYEAR_VOLC(KVC),JVC,JVCR
               stop 1
            END IF
            IF (KVC.GE.2) THEN
               IF (IYEAR_VOLC(KVC)-IYEAR_VOLC(KVC-1).NE.1) THEN
                  WRITE(6,*)' Volcanic file must have years increasing'
                  WRITE(6,*)' sequentially (i.e. every year present)'
                  WRITE(6,*)IYEAR_VOLC(KVC-1),IYEAR_VOLC(KVC)
                  stop 1
	       END IF
	    END IF
            IYEAR_VOLC(KVC)=IYEAR_VOLC(KVC)+NVOLC_OFF
         END DO
      END DO
 1191 CLOSE(UNIT=1191)
      NVOLYEARS=KVC-1
c
      WRITE(6,*)' Number of years in volcanic file = ',NVOLYEARS
      WRITE(6,*)' Start/end year= ',IYEAR_VOLC(1),IYEAR_VOLC(NVOLYEARS)
c
*/
*/   Next bit is from Peters version of Andrews update
*/
*/ Simon Tett 19/12/01
*/  volvar_crowley is a version of volvar_right_new that
*/ has bands at +/30 and equator rather than at +/-45 and the equator.
*/ use crowley_volc.mod for the actual forcing history. It also checks
*/ that year is between 1400 and 2000 (inclusive)
*/
*/ Peter Stott  23/12/99
*/ volvar_right_new is version of volvar_right that runs into the future
*/ using a constant value of volcanic forcing given by its value in 1999
*/ which has dropped to zero - set to 1 to avoid problems with zero
*/
*/ volvar_right is a corrected version of volvar, which was used in some
*/ expts at vn4.4.  An indexing error in volvar meant that the volcanic
*/ effect was striped within each PE domain rather than the intended
*/ global variation.  This also implied different results according to
*/ PE decomposition.
*/
*/  Mod volvar for 4.5 to pass an array of volcanic aerosol (not defined
*/     herein - use Satoetal for the Sato & al (1993) timeseries) into
*/     HadCM3 radiation code (which would otherwise be using a
*/     climatological amount of such aerosol, but which takes it as a
*/     mass loading, not optical depth).  One line-number change from
*/     the 4.4 mod was needed - but more importantly, this one corrects
*/     the indexing which meant previous T3E volcano runs had been
*/     multiply striped, i.e. the 4 numbers for the 4 quarterspheres
*/     had been used 4 times *on each processor*.
*/  http://www_hc/~hadeb/fcgmenu.html has some discussion & I wrote
*/    a brief report on natural forcings of climate 12/97.          WJI
*/
*DECLARE RAD_CTL1
*/
*I RAD_CTL1.118
!*I RAD_CTL1.118
     &      VOLCMASS(P_FIELDDA),      ! VOLCTS expanded to full fields,
!     converted to mass loading & possibly multiplied by a fudge factor

!*I RAD_CTL1.118 end
*I RAD_CTL1.140
!*I RAD_CTL1.140
     &   I30N, IEQR, I30S,              ! Indices for rows at 30' & 0'.
!*I RAD_CTL1.140 end
*I RAD_CTL1.159
!*I RAD_CTL1.159
     &       MASCON,      ! Conversion factor from optical depth to mass
!                         !     - can also incorporate fudge factor !
!*I RAD_CTL1.159 end
*I ADB2F404.928
!*I ADB2F404.928
!*B ADB2F404.929
      PARAMETER ( MASCON =
     &    .0001 * 1.16898 / ( 6.09715E+03 + 4.60178E-04 ))
!     .0001 converts the numbers in the DATA statement to optical depth.
!     1.16898 converts .55 micron optical depth to the Slingo (1989)
!     band-1 optical depth (from the HadCM2 mod) & then we divide by
!     the total k (scattering+absorption) from spec3a_sw_3_tknlaero
!     for bands 2 & 3.  (This may or may not be strictly correct - I
!     think the 1.16898 is legitimately for the old band 1 but it may
!     have been derived for the new bands 2 & 3.)
!     A fudge factor of 1.5 or so could also be included here.
*I RAD_CTL1.162
*CALL VOLC
      CHARACTER*22 FILENAMEVOUT
      INTEGER I_YEAR_AOD
*I RAD_CTL1.330

CL  Expand aerosol optical depth time series to global field, ignoring
CL    haloes, which are not passed down:
CL    datastart(2) (in comdeck PARVARS) gives the index in the global
CL    field of the first non-halo row of this processor.
C
        I30N = glsize(2)/3   + 1 - datastart(2) + offy
        IEQR = glsize(2)/2   + 1 - datastart(2) + offy
        I30S = 2*glsize(2)/3 + 1 - datastart(2) + offy
C
C       Peter Hopcroft Feb 2020:
C       Output to a .dat file so we can keep track of the model
C
        write(6,'(1x,a,10(1x,i8))')'Volcanic AOD: current year'
     &      ,i_year,i_month
     &      ,iyear_volc(1),nvolyears,iyear_volc(nvolyears)
C
        if (i_year.le.iyear_volc(1)) then
           i_year_aod=1
           if (i_year.lt.iyear_volc(1)) then
           write(6,'(1x,a,10(1x,i8))')
     &	   'Volcanic AOD WARNING: aerosol year reset to min'
     &            ,i_year,iyear_volc(1)
           end if
        else if (i_year.ge.iyear_volc(nvolyears)) then
           i_year_aod=nvolyears
           if (i_year.gt.iyear_volc(nvolyears)) then
           write(6,'(1x,a,10(1x,i8))')
     & 	   'Volcanic WARNING: aerosol year reset '
     &            ,i_year,iyear_volc(nvolyears)
           end if
        else
           i_year_aod=-9999999
           do i=1,nvolyears
              if (i_year.eq.iyear_volc(i)) i_year_aod=i
           end do
           if (i_year_aod.eq.-9999999) then
              write(6,'(1x,a,10(1x,i8))')
     &	      'Volcanic failure: Failed to locate i_year_aod',i_year
              stop 1
           else
              write(6,'(1x,a,10(1x,i8))')
     &	      'Volcanic aod year index',i_year,i_year_aod
           end if
        end if

        if (mype.eq.0.and.i_day.eq.1.and.i_hour.eq.0) then

         filenamevout=expt_id//job_id//'a#volcanic.dat'
         inquire(file=trim(filenamevout),exist=lexist)
         if (lexist) then
            write(6,'(a)')' Opening file to append volc '
     &                    //trim(filenamevout)
         else
            write(6,'(a)')' Opening new file to write volc'
     &                    //trim(filenamevout)
         end if
         open(unit=19,file=filenamevout,form='formatted',
     :        status='unknown',position='APPEND')
         write(6,'(1x,a,10(1x,i8))')'Volcanic AOD ',
     &          I_YEAR,I_MONTH,i_YEAR_AOD,
     &          VOLCTS(1,I_MONTH,I_YEAR_AOD),
     &          VOLCTS(2,I_MONTH,I_YEAR_AOD),
     &          VOLCTS(3,I_MONTH,I_YEAR_AOD),
     &          VOLCTS(4,I_MONTH,I_YEAR_AOD)

         write(19,'(1x,a,10(1x,i8))')
     &          'YEAR,MONTH,AOD values:',
     &          I_YEAR,I_MONTH,
     &          VOLCTS(1,I_MONTH,I_YEAR_AOD),
     &          VOLCTS(2,I_MONTH,I_YEAR_AOD),
     &          VOLCTS(3,I_MONTH,I_YEAR_AOD),
     &          VOLCTS(4,I_MONTH,I_YEAR_AOD)
         close(unit=19)
      end if
C
C  The +1 in combination with the rounding of the INTEGER division
C     gives the right place, given there being one more row of data
C     on the first row of processors.
CC NB data is ordered (in data statements from S to N)
CC This is diff from original code which had ordering other way round
C
        DO ROW=1+offy, MIN(I30N,P_ROWS-offy) !! 30N to Pole.
          DO I=1, ROW_LENGTH
           VOLCMASS(I+(ROW-1)*ROW_LENGTH) =
     &       MASCON * VOLCTS(4,I_MONTH,I_YEAR_AOD)
          ENDDO
        ENDDO
        IF ( I30N .GE. offy .AND. I30N .LT. P_ROWS-offy ) THEN
          DO I=1, ROW_LENGTH
!! mix of equator and north of 30N
            VOLCMASS(I+I30N*ROW_LENGTH) = .5 * MASCON *
     &(VOLCTS(4,I_MONTH,I_YEAR_AOD) +
     & VOLCTS(3,I_MONTH,I_YEAR_AOD))
          ENDDO
        ENDIF
        DO ROW=MAX(1+offy,I30N+2), MIN(IEQR,P_ROWS-offy)
 !! eq to 30N
          DO I=1, ROW_LENGTH
           VOLCMASS(I+(ROW-1)*ROW_LENGTH) =
     &      MASCON * VOLCTS(3,I_MONTH,I_YEAR_AOD)
          ENDDO
        ENDDO
        IF ( IEQR .GE. offy .AND. IEQR .LT. P_ROWS-offy ) THEN
!! mix of eqs
          DO I=1, ROW_LENGTH
            VOLCMASS(I+IEQR*ROW_LENGTH) = .5 * MASCON *
     &(VOLCTS(3,I_MONTH,I_YEAR_AOD) +
     &VOLCTS(2,I_MONTH,I_YEAR_AOD))
          ENDDO
        ENDIF
        DO ROW=MAX(1+offy,IEQR+2), MIN(I30S,P_ROWS-offy)
!! 30S to eq.
          DO I=1, ROW_LENGTH
           VOLCMASS(I+(ROW-1)*ROW_LENGTH) =
     &      MASCON * VOLCTS(2,I_MONTH,I_YEAR_AOD)
          ENDDO
        ENDDO
        IF ( I30S .GE. offy .AND. I30S .LT. P_ROWS-offy ) THEN
          DO I=1, ROW_LENGTH
!! mix of eq and south polar row.
            VOLCMASS(I+I30S*ROW_LENGTH) = .5 * MASCON *
     & (VOLCTS(2,I_MONTH,I_YEAR_AOD) +
     &  VOLCTS(1,I_MONTH,I_YEAR_AOD))
          ENDDO
        ENDIF
        DO ROW=MAX(1+offy,I30S+2), P_ROWS-offy
!! 90S to 30S
          DO I=1, ROW_LENGTH
           VOLCMASS(I+(ROW-1)*ROW_LENGTH) =
     &      MASCON * VOLCTS(1,I_MONTH,I_YEAR_AOD)
          ENDDO
        ENDDO
C
*/
*/  The added argument has to share a line with an existing one, as the
*/   code on the library has reached the limit of 99 continuation lines.
!*I RAD_CTL1.330 end
*D ADB2F404.994
!*D ADB2F404.994
     &        DISS_SULPHATE(FIRST_POINT_SULPC, 1),VOLCMASS(FIRST_POINT),
!*D ADB2F404.994 end
*I ADB2F404.1024
!*I ADB2F404.1024
     &        VOLCMASS(FP_LOCAL(I)),
!*I ADB2F404.1024 end
*/
*DECLARE LWRAD3A
*/
*I ADB2F404.635
!*I ADB2F404.635
     &   , VOLCMASS
!*I ADB2F404.635 end
*I ADB1F401.516
!*I ADB1F401.516
     &   , VOLCMASS(NPD_FIELD)
!             Mass of stratospheric volcanic aerosol at each point
!*I ADB1F401.516 end
*I ADB1F402.516
!*I ADB1F402.516
     &      , VOLCMASS
!*I ADB1F402.516 end
*/
*DECLARE SWRAD3A
*/
*/
*I ADB2F404.1507
!*I ADB2F404.1507
     &   , VOLCMASS
!*I ADB2F404.1507 end
*I ADB1F401.1044
!*I ADB1F401.1044
     &   , VOLCMASS(NPD_FIELD)
!             Mass of stratospheric volcanic aerosol at each point
!*I ADB1F401.1044 end
*I ADB1F402.724
!*I ADB1F402.724
     &      , VOLCMASS
!*I ADB1F402.724 end
*/
*DECLARE FILL3A
*/
*I ADB1F402.161
!*I ADB1F402.161
     &   , VOLCMASS
!*I ADB1F402.161 end
*I ADB1F402.200
!*I ADB1F402.200
     &   , VOLCMASS(NPD_FIELD)
!             Mass of stratospheric volcanic aerosol at each point
!JME Pass the imposed volcanic aerosol down into the climatology
!*I ADB1F402.200 end
*I ADB2F404.261
!*I ADB2F404.261
     &      , VOLCMASS
!*I ADB2F404.261 end
*I ADB2F404.366
!*I ADB2F404.366
     &      , VOLCMASS
!*I ADB2F404.366 end
*I ADB2F404.414
!*I ADB2F404.414
     &   , VOLCMASS(NPD_FIELD)
!             Mass of stratospheric volcanic aerosol at each point
!*I ADB2F404.414 end
*D ADB2F404.461,462
!*D ADB2F404.461,462
!JME Replace N_AEROSOL with the hard-wired 5 of this climatology
!JME        IF ( I .LT. N_AEROSOL ) THEN
            IF ( I .LT. 5 ) THEN
!JME Add suffix _CLIM to aerosols.
               AEROSOL_MIX_RATIO_CLIM(L,NLEVS+1-TRINDX(LG),I) = 0.
             ELSE
               AEROSOL_MIX_RATIO_CLIM(L,NLEVS+1-TRINDX(LG),I) =
     &                                                VOLCMASS(LG) * G /
!*D ADB2F404.461,462 end
*I ADB2F404.464
!*I ADB2F404.464
            ENDIF
!*I ADB2F404.464 end
