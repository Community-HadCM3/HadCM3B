#==============================================================================
# RCS Header:
#   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/build/make_inc/files.mk,v $]
#   Revision     [$Revision: 1.5.2.1 $]     Named [$Name: release#2_9_b5 $]
#   Last checkin [$Date: 2001/12/06 10:14:30 $]
#   Author       [$Author: frpb $]
#==============================================================================

#                        GCOM Makefile Include File

#                   This file should not need to be edited

# *****************************COPYRIGHT*******************************
# (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved. 
# Please refer to Copyright file in top level GCOM directory
#                 for further details
# *****************************COPYRIGHT*******************************

GC_SRC= gc__errlim.F \
        gc__get_swap_location.F \
        gc__init_internals.F \
        gc__lock_lost.F \
        gc_abort.F \
        gc_bbcast.F \
        gc_brecv.F \
        gc_bsend.F \
        gc_cbcast.F \
        gc_config.F \
        gc_crecv.F \
        gc_csend.F \
        gc_exit.F \
        gc_getopt.F \
        gc_gsync.F \
        gc_ibcast.F \
        gc_imax.F \
        gc_imin.F \
        gc_init.F \
        gc_irecv.F \
        gc_isend.F \
        gc_isum.F \
        gc_me.F \
        gc_nproc.F \
        gc_rbcast.F \
        gc_rmax.F \
        gc_rmin.F \
        gc_rrecv.F \
        gc_rsend.F \
        gc_rsum.F \
        gc_rsumr.F \
        gc_setopt.F \
        gc_ssync.F

GC_COMMON_INC= \
        ${INCLUDE_DIR}/gc__init_common.h \
        ${INCLUDE_DIR}/gc__nam_common.h \
        ${INCLUDE_DIR}/gc__nam_flags_common.h \
        ${INCLUDE_DIR}/gc__opts_common.h \
        ${INCLUDE_DIR}/gc__shm_char_common.h \
        ${INCLUDE_DIR}/gc__shm_common.h \
        ${INCLUDE_DIR}/gc__timeout_common.h
GC_PROLOG_INC= \
        ${INCLUDE_DIR}/gc_aix.h \
        ${INCLUDE_DIR}/gc_com.h \
        ${INCLUDE_DIR}/gc_constants.h \
        ${INCLUDE_DIR}/gc_interface.h \
        ${INCLUDE_DIR}/gc_limits.h \
        ${INCLUDE_DIR}/gc_mtags.h \
        ${INCLUDE_DIR}/gc_precision.h \
        ${INCLUDE_DIR}/gc_prolog.h \
        ${INCLUDE_DIR}/gc_shm_conf.h

GCG_SRC= gcg__creat.F \
         gcg__errlim.F \
         gcg__init_internals.F \
         gcg__mpi_rank.F \
         gcg__shmsync.F \
         gcg_config.F \
         gcg_ibcast.F \
         gcg_imax.F \
         gcg_imin.F \
         gcg_isum.F \
         gcg_me.F \
         gcg_ralltoalle.F \
         gcg_rbcast.F \
         gcg_rmax.F \
         gcg_rmin.F \
         gcg_rsum.F \
         gcg_rsumr.F \
         gcg_rvecshift.F \
         gcg_rvecsumf.F \
         gcg_rvecsumr.F \
         gcg_split.F \
         gcg_ssync.F

GCG_COMMON_INC= \
         ${INCLUDE_DIR}/gcg__barrier_common.h \
         ${INCLUDE_DIR}/gcg__grmpi_common.h \
         ${INCLUDE_DIR}/gcg__grstore_common.h \
         ${INCLUDE_DIR}/gcg__rotate_common.h \
         ${INCLUDE_DIR}/gcg__split_common.h \
         ${INCLUDE_DIR}/gcg__wait_common.h

GCG_PROLOG_INC= \
          ${GC_PROLOG_INC} \
          ${INCLUDE_DIR}/gcg_constants.h \
          ${INCLUDE_DIR}/gcg_limits.h \
          ${INCLUDE_DIR}/gcg_mtags.h \
          ${INCLUDE_DIR}/gcg_prolog.h
          
SGI64MPIFIX_F_SRC= mpi_f_fix.f
SGI64MPIFIX_C_SRC= mpi_c_fix.c

SGI64SHMEMFIX_F_SRC= shmem_f_fix.f
SGI64SHMEMFIX_C_SRC= shmem_c_fix.c

