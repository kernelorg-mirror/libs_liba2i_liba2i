# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_CONFIGURE_BUILD_DEPENDS_PKGCONF_PKGCONF_INCLUDED
MAKEFILE_CONFIGURE_BUILD_DEPENDS_PKGCONF_PKGCONF_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/directory_variables/src.mk
include $(MAKEFILEDIR)/configure/version.mk


# Compat
ifndef PKG_CONFIG
PKG_CONFIG ::= pkgconf
endif


PKGCONF_ENV          ::= PKG_CONFIG_PATH=$(PCDIR)
DEFAULT_PKGCONFFLAGS ::=
ifndef PKGCONFFLAGS
PKGCONFFLAGS         ::=
endif
ifndef PKGCONFFLAGS_
PKGCONFFLAGS_        ::= $(DEFAULT_PKGCONFFLAGS) $(PKGCONFFLAGS)
endif
ifndef PKGCONF
PKGCONF              ::= $(PKG_CONFIG)
endif
PKGCONF_CMD          ::= $(PKGCONF_ENV) $(PKGCONF) $(PKGCONFFLAGS_)


pc      ::= $(libname)-uninstalled
LIB_pc  ::= $(PCDIR)/$(pc).pc
pc_reqs ::= $(shell $(PKGCONF_CMD) --print-requires-private $(pc)) $(pc)


endif  # include guard
