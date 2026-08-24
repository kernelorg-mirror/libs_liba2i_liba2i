# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_LINT_C_CPPLINT_INCLUDED
MAKEFILE_LINT_C_CPPLINT_INCLUDED ::= 1


include $(MAKEFILEDIR)/build/examples/src.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/touch.mk
include $(MAKEFILEDIR)/configure/build-depends/cpplint/cpplint.mk
include $(MAKEFILEDIR)/configure/directory_variables/build.mk
include $(MAKEFILEDIR)/configure/directory_variables/src.mk
include $(MAKEFILEDIR)/src/tu.mk


ext ::= .lint-c.cpplint.touch


tgts_TU_h ::= $(patsubst $(INCLUDEDIR)/%, $(builddir)/%$(ext), $(TU_h))
tgts_TU_c ::= $(patsubst $(SRCLIBDIR)/%,  $(builddir)/%$(ext), $(TU_c))
tgts_TU   ::= $(tgts_TU_h) $(tgts_TU_c)
tgts_EX   ::= $(patsubst %, %$(ext), $(_EX_TU_src))
tgts      ::= $(tgts_TU) $(tgts_EX)


$(tgts_TU_h): $(builddir)/%$(ext): $(INCLUDEDIR)/%
$(tgts_TU_c): $(builddir)/%$(ext): $(SRCLIBDIR)/%
$(tgts_TU): %$(ext): | %.d
$(tgts_EX): %$(ext): %
$(tgts): $(CPPLINT_CONF) $(MK) | $$(@D)/


$(tgts):
	$(info	$(INFO_)CPPLINT		$@)
	$(CPPLINT) $(CPPLINTFLAGS_) $< >/dev/null
	$(TOUCH) $@


.PHONY: lint-c-cpplint
lint-c-cpplint: $(tgts);


undefine ext
undefine tgts_TU_h
undefine tgts_TU_c
undefine tgts_TU
undefine tgts_EX
undefine tgts


endif  # include guard
