# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_LINT_C_CLANG_TIDY_INCLUDED
MAKEFILE_LINT_C_CLANG_TIDY_INCLUDED ::= 1


include $(MAKEFILEDIR)/build/_.mk
include $(MAKEFILEDIR)/build/examples/src.mk
include $(MAKEFILEDIR)/configure/build-depends/clang/clang.mk
include $(MAKEFILEDIR)/configure/build-depends/clang-tidy/clang-tidy.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/touch.mk
include $(MAKEFILEDIR)/configure/build-depends/cpp/cpp.mk
include $(MAKEFILEDIR)/configure/build-depends/sed/sed.mk
include $(MAKEFILEDIR)/configure/directory_variables/build.mk
include $(MAKEFILEDIR)/configure/directory_variables/src.mk
include $(MAKEFILEDIR)/src/tu.mk


ext ::= .lint-c.clang-tidy.touch


tgts_TU_h ::= $(patsubst $(INCLUDEDIR)/%, $(builddir)/%$(ext), $(TU_h))
tgts_TU_c ::= $(patsubst $(SRCLIBDIR)/%,  $(builddir)/%$(ext), $(TU_c))
tgts_TU   ::= $(tgts_TU_h) $(tgts_TU_c)
tgts_EX   ::= $(patsubst %, %$(ext), $(_EX_TU_src))
tgts      ::= $(tgts_TU) $(tgts_EX)


$(tgts_TU_h): $(builddir)/%$(ext): $(INCLUDEDIR)/%
$(tgts_TU_c): $(builddir)/%$(ext): $(SRCLIBDIR)/%
$(tgts_TU): %$(ext): | %.d
$(tgts_EX): %$(ext): %
$(tgts): $(CLANG_TIDY_CONF) $(MK) | $$(@D)/


$(tgts):
	$(info	$(INFO_)CLANG_TIDY	$@)
	$(CLANG_TIDY) $(CLANG_TIDYFLAGS_) $< -- $(CLANGFLAGS_) $(CPPFLAGS_) 2>&1 \
	| $(SED) '/generated\.$$/d' >&2
	$(TOUCH) $@


.PHONY: lint-c-clang-tidy
lint-c-clang-tidy: $(tgts);


undefine ext
undefine tgts_TU_h
undefine tgts_TU_c
undefine tgts_TU
undefine tgts_EX
undefine tgts


endif  # include guard
