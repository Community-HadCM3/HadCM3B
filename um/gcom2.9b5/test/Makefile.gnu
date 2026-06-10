#==============================================================================
# RCS Header:
#   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/test/Makefile,v $]
#   Revision     [$Revision: 1.3.1.1 $]     Named [$Name: release#2_9_b5 $]
#   Last checkin [$Date: 2001/12/06 10:14:40 $]
#   Author       [$Author: frpb $]
#==============================================================================

SRC=a2a_test.F \
    gsync_test.F \
    imax_test.F \
    isum_test.F \
    gcgibcast_test.F \
    ibcast_test.F \
    isend_test.F \
    main.F
#    farg.F \


OBJ=$(SRC:.F=.o)
EXE=test.exe
LIBNAME=gcom_mpi_buffered_sgi_i8r8

FORT=mpif90
LOAD=mpif90

INC=../build/include

#LOADOPTS=-L ../lib -l$(LIBNAME) -Bstatic
LOADOPTS=-L../lib -l$(LIBNAME)

OPT= -fdefault-integer-8 -fdefault-real-8 -O3 -static -ffree-line-length-none -fallow-argument-mismatch

.F.o:
	$(FORT) -c -I$(INC) $(OPT) $<

.f.o:
	$(FORT) -c -I$(INC) $(OPT) $<

$(EXE): $(OBJ)
#	$(LOAD) $(OBJ) farg.o $(LOADOPTS) $(OPT) -o $(EXE)
	$(LOAD) $(OBJ) $(LOADOPTS) -o $(EXE) 

clean:
	\rm $(OBJ)

spotless:
	\rm $(OBJ) $(EXE)
