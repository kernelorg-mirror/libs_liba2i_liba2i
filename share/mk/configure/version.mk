# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_CONFIGURE_VERSION_INCLUDED
MAKEFILE_CONFIGURE_VERSION_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/coreutils/echo.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/cut.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/sort.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/stat.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/tail.mk
include $(MAKEFILEDIR)/configure/build-depends/findutils/find.mk
include $(MAKEFILEDIR)/configure/build-depends/findutils/xargs.mk
include $(MAKEFILEDIR)/configure/build-depends/git/git.mk
include $(MAKEFILEDIR)/configure/build-depends/grep/grep.mk
include $(MAKEFILEDIR)/configure/build-depends/sed/sed.mk
include $(MAKEFILEDIR)/configure/verbose.mk


projname      ::= liba2i
ifndef VERSION
VERSION       ::= $(shell $(GIT) describe --dirty | $(SED) 's/$(projname)-//')
endif
ifndef EXTRAVERSION
EXTRAVERSION  ::=
endif


ifndef DISTVERSION
DISTVERSION   ::= $(VERSION)$(EXTRAVERSION)
endif
ifndef DISTNAME
DISTNAME      ::= $(projname)-$(DISTVERSION)
endif


MAJOR_VERSION ::= $(shell $(ECHO) $(DISTVERSION) | $(CUT) -f1 -d. )
ifndef libname
libname       ::= $(projname)
endif
ifndef SONAME
SONAME        ::= $(libname).so.$(MAJOR_VERSION)
endif
ifndef REALNAME
REALNAME      ::= $(libname).so.$(DISTVERSION)
endif
ifndef LINKERNAME
LINKERNAME    ::= $(libname).so
endif


DISTFILESCMD ::= \
	$(FIND) $(srcdir) -not -type d \
	| $(GREP) -v '^$(srcdir)/.git$$' \
	| $(GREP) -v '^$(srcdir)/.git/' \
	| $(GREP) -v '^$(srcdir)/.tmp/' \
	| $(GREP) -v '^$(srcdir)/.dist/' \
	| $(SORT)

DISTDATECMD ::= \
	$(ECHO) '$(DISTVERSION)' \
	| if $(GREP) -- '-dirty$$' >/dev/null; then \
		$(DISTFILESCMD) \
		| $(XARGS) $(STAT) -c %y \
		| $(SORT) -n \
		| $(TAIL) -n1; \
	else \
		$(GIT) log -1 --format='%cD'; \
	fi;


ifndef DISTDATE
DISTDATE ::= $(shell $(DISTDATECMD))
endif


MANPAGEDATECMD = $(GIT) log --format=%cs -1 -- $< $(HIDE_ERR)


endif  # include guard
