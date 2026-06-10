#==============================================================================
# RCS Header:
#   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/build/extras/sgi_64_shmem_fix/Makefile,v $]
#   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
#   Last checkin [$Date: 2001/12/06 10:13:24 $]
#   Author       [$Author: frpb $]
#==============================================================================

#                    Extras/SGI SHMEM 64bit fix - GCOM Makefile

# *****************************COPYRIGHT*******************************
# (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved. 
# Please refer to Copyright file in top level GCOM directory
#                 for further details
# *****************************COPYRIGHT*******************************

# "user_inc.mk" contains all the macro definitions and anything user-editable
# There should be no need to edit this Makefile itself.


include ${GC_TOPDIR}/make_inc/user_inc.mk
include ${GC_TOPDIR}/make_inc/sys_inc.mk
include ${GC_TOPDIR}/make_inc/files.mk
include ${GC_TOPDIR}/make_inc/rules.mk

COMPONENT=Extras:SGI_64bit_SHMEM_fix

all : 
	@${ECHO} "========================================================="
	@${ECHO} \*\*\* Compiling ${UPACKAGE}-${COMPONENT}
	@${ECHO}
	@${MAKE} gcom-sgi64shmemfix GC_VERSION=${GC_VERSION} \
                                    GC_TOPDIR=${GC_TOPDIR} \
                                    GC_BUILD_DATE="${GC_BUILD_DATE}"
	@${ECHO}
	@${ECHO} "========================================================="
	@${ECHO}

gcom-sgi64shmemfix : ${GC_LIB}

${GC_LIB} : ${SGI64SHMEMFIX_OBJ} 

gc__stamp.o : ${SGI64SHMEMFIX_F_SRC} ${SGI64SHMEMFIX_C_SRC}

clean:
	@${ECHO} \*\*\* Deleting files from ${UPACKAGE}-${COMPONENT}
	${DELETE} ${SGI64SHMEMFIX_OBJ} 
