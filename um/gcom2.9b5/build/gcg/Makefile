#==============================================================================
# RCS Header:
#   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/build/gcg/Makefile,v $]
#   Revision     [$Revision: 1.5.2.1 $]     Named [$Name: release#2_9_b5 $]
#   Last checkin [$Date: 2001/12/06 10:14:25 $]
#   Author       [$Author: frpb $]
#==============================================================================

#                         GCG - GCOM Makefile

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

COMPONENT=GCG

all : 
	@${ECHO} "========================================================="
	@${ECHO} \*\*\* Compiling ${UPACKAGE}-${COMPONENT}
	@${ECHO}
	@${MAKE} gcom-gcg GC_VERSION=${GC_VERSION} \
                          GC_TOPDIR=${GC_TOPDIR} \
                          GC_BUILD_DATE="${GC_BUILD_DATE}"
	@${ECHO}
	@${ECHO} "========================================================="
	@${ECHO}

gcom-gcg : ${GC_LIB}

${GC_LIB} : ${GCG_OBJ}

include ${GC_TOPDIR}/make_inc/gcg_depend.mk

clean:
	@${ECHO} \*\*\* Deleting files from ${UPACKAGE}-${COMPONENT}
	${DELETE} ${GCG_OBJ}
