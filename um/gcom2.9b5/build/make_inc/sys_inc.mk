#==============================================================================
# RCS Header:
#   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/build/make_inc/sys_inc.mk,v $]
#   Revision     [$Revision: 1.15.1.1 $]     Named [$Name: release#2_9_b5 $]
#   Last checkin [$Date: 2001/12/06 10:14:34 $]
#   Author       [$Author: frpb $]
#==============================================================================

#                        GCOM Makefile Include File

#                   This file should not need to be edited

# *****************************COPYRIGHT*******************************
# (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved. 
# Please refer to Copyright file in top level GCOM directory
#                 for further details
# *****************************COPYRIGHT*******************************

LPACKAGE=gcom
UPACKAGE=GCOM

GC_ID=${GC_TYPE}${GC_USER_ID}

LIBNAME=lib${LPACKAGE}_${GC_ID}.a
GC_LIB=${LIBDIR}/${LIBNAME}
GC_LOG=${LOGDIR}/${LPACKAGE}_${GC_ID}.log

INCLUDE_DIR=${GC_TOPDIR}/include
FINC=-I${INCLUDE_DIR}
CINC=-I${INCLUDE_DIR}
GC_FDIR=-DGC_VERSION='"${GC_VERSION}"' \
        -DGC_DESCRIP='"${GC_DESCRIP}"' \
        -DGC_BUILD_DATE='"${GC_BUILD_DATE}"'

GC_OBJ=${GC_SRC:.F=.o} gc__stamp.o
GCG_OBJ=${GCG_SRC:.F=.o} gc__stamp.o

SGI64MPIFIX_OBJ=${SGI64MPIFIX_F_SRC:.f=.o} \
                ${SGI64MPIFIX_C_SRC:.c=.o} \
                gc__stamp.o

SGI64SHMEMFIX_OBJ=${SGI64SHMEMFIX_F_SRC:.f=.o} \
                  ${SGI64SHMEMFIX_C_SRC:.c=.o} \
                  gc__stamp.o
