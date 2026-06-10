/*=============================================================================
*  RCS Header:
*   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/build/extras/sgi_64_shmem_fix/shmem_c_fix.c,v $]
*   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
*   Last checkin [$Date: 2001/12/06 10:13:26 $]
*   Author       [$Author: frpb $]
*/=============================================================================

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <time.h>
#include <fortran.h>

/* -------------------------------------------------------------- */

void shmem_real8_sum_to_all(target64,source64,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk64,pSync64)

double *target64,*source64,*pWrk64;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_double_sum_to_all(target64,source64,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk64,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_real4_sum_to_all(target32,source32,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk32,pSync64)

float *target32,*source32,*pWrk32;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_float_sum_to_all(target32,source32,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk32,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_int8_sum_to_all(target64,source64,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk64,pSync64)

long *target64,*source64,*pWrk64;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_long_sum_to_all(target64,source64,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk64,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_real8_min_to_all(target64,source64,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk64,pSync64)

double *target64,*source64,*pWrk64;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_double_min_to_all(target64,source64,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk64,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_int8_min_to_all(target64,source64,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk64,pSync64)

long *target64,*source64,*pWrk64;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_long_min_to_all(target64,source64,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk64,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_real4_min_to_all(target32,source32,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk32,pSync64)

float *target32,*source32,*pWrk32;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_float_min_to_all(target32,source32,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk32,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_real8_max_to_all(target64,source64,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk64,pSync64)

double *target64,*source64,*pWrk64;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_double_max_to_all(target64,source64,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk64,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_real4_max_to_all(target32,source32,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk32,pSync64)

float *target32,*source32,*pWrk32;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_float_max_to_all(target32,source32,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk32,pSync64);
                        
}

/* -------------------------------------------------------------- */

void shmem_int8_max_to_all(target64,source64,nreduce64,PE_start64,
                            logPE_stride64,PE_size64,pWrk64,pSync64)

long *target64,*source64,*pWrk64;
long *nreduce64,*PE_start64,*logPE_stride64,*PE_size64,*pSync64;

{

int nreduce32,PE_start32,logPE_stride32,PE_size32;

nreduce32=*nreduce64;
PE_start32=*PE_start64;
logPE_stride32=*logPE_stride64;
PE_size32=*PE_size64;

shmem_long_max_to_all(target64,source64,nreduce32,PE_start32,
                        logPE_stride32,PE_size32,pWrk64,pSync64);
                        
}

/* -------------------------------------------------------------- */
