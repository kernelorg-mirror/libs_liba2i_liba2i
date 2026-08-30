# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_CONFIGURE_BUILD_DEPENDS_BINUTILS_LD_INCLUDED
MAKEFILE_CONFIGURE_BUILD_DEPENDS_BINUTILS_LD_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/cpp/cpp.mk
include $(MAKEFILEDIR)/configure/build-depends/gcc/cc.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/echo.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/mktemp.mk
include $(MAKEFILEDIR)/configure/build-depends/pkgconf/pkgconf.mk
include $(MAKEFILEDIR)/configure/build-depends/sed/sed.mk
include $(MAKEFILEDIR)/configure/verbose.mk
include $(MAKEFILEDIR)/configure/version.mk


ifndef LD
ifeq ($(CC_VENDOR),gcc)
LD ::= $(CC) $(CFLAGS_) $(CPPFLAGS_)
else ifeq ($(CC_VENDOR),clang)
LD ::= $(CC) $(CFLAGS_) $(CPPFLAGS_)
else
LD ::= ld
endif
endif


LD_HAS_FUSE_LINKER_PLUGIN ::= \
	$(shell \
		tmp=$$($(MKTEMP) --suffix=.o); \
		$(ECHO) 'int main(void) {}' \
		| $(CC) -x c -c -o $$tmp /dev/stdin $(HIDE_ERR); \
		$(LD) -fuse-linker-plugin -o /dev/null $$tmp $(HIDE_ERR) \
		&& $(ECHO) yes \
		|| $(ECHO) no; \
	)


DEFAULT_LDFLAGS ::= \
	-shared \
	-Wl,-soname,$(SONAME) \
	-Wl,--as-needed \
	-Wl,--no-allow-shlib-undefined \
	-Wl,--no-copy-dt-needed-entries \
	-Wl,--no-undefined \
	$(shell $(PKGCONF_CMD) --libs-only-L $(pc_reqs) $(HIDE_ERR)) \
	$(shell $(PKGCONF_CMD) --libs-only-other $(pc_reqs) $(HIDE_ERR))

ifeq ($(LD_HAS_FUSE_LINKER_PLUGIN),yes)
DEFAULT_LDFLAGS += -fuse-linker-plugin
endif

ifndef LDFLAGS
LDFLAGS         ::=
endif
ifndef LDFLAGS_
LDFLAGS_        ::= $(DEFAULT_LDFLAGS) $(LDFLAGS)
endif


DEFAULT_LDLIBS ::= \
	$(filter-out -la2i, $(shell $(PKGCONF_CMD) --libs-only-l $(pc_reqs) $(HIDE_ERR))) \
	$(shell $(SED) -n '/^Libs.private: /s///p' $(LIB_pc))
ifndef LDLIBS
LDLIBS         ::=
endif
ifndef LDLIBS_
LDLIBS_        ::= $(DEFAULT_LDLIBS) $(LDLIBS)
endif


endif  # include guard
