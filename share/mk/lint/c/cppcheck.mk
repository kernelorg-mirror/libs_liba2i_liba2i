# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_LINT_C_CPPCHECK_INCLUDED
MAKEFILE_LINT_C_CPPCHECK_INCLUDED ::= 1


include $(MAKEFILEDIR)/build/_.mk
include $(MAKEFILEDIR)/build/examples/src.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/touch.mk
include $(MAKEFILEDIR)/configure/build-depends/cppcheck/cppcheck.mk
include $(MAKEFILEDIR)/configure/directory_variables/build.mk
include $(MAKEFILEDIR)/configure/directory_variables/src.mk
include $(MAKEFILEDIR)/src/tu.mk


ext ::= .lint-c.cppcheck.touch


tgts_TU_h ::= $(patsubst $(INCLUDEDIR)/%, $(builddir)/%$(ext), $(TU_h))
tgts_TU_c ::= $(patsubst $(SRCLIBDIR)/%,  $(builddir)/%$(ext), $(TU_c))
tgts_TU   ::= $(tgts_TU_h) $(tgts_TU_c)
tgts_LIB  ::= $(builddir)/$(libname)$(ext)
tgts_EX   ::= $(patsubst %, %$(ext), $(_EX_TU_src))
tgts      ::= \
	$(tgts_TU) \
	$(tgts_LIB) \
	$(tgts_EX)


$(tgts_TU_h): $(builddir)/%$(ext): $(INCLUDEDIR)/%
$(tgts_TU_c): $(builddir)/%$(ext): $(SRCLIBDIR)/%
$(tgts_TU): %$(ext): | %.d
$(tgts_LIB): $(TU_c) $(TU_h)
$(tgts_EX): %$(ext): %
$(tgts): $(CPPCHECK_SUPPRESS) $(MK) | $$(@D)/


$(tgts_TU):
	$(info	$(INFO_)CPPCHECK	$@)
	$(CPPCHECK) $(CPPCHECKFLAGS_) -I $(INCLUDEDIR) -I $(srcdir) $<
	$(TOUCH) $@

$(tgts_LIB):
	$(info	$(INFO_)CPPCHECK	$@)
	$(CPPCHECK) $(CPPCHECKFLAGS_) -I $(INCLUDEDIR) -I $(srcdir) $(TU_c) $(TU_h)
	$(TOUCH) $@

$(tgts_EX):
	$(info	$(INFO_)CPPCHECK	$@)
	$(CPPCHECK) $(CPPCHECKFLAGS_) $<
	$(TOUCH) $@


.PHONY: lint-c-cppcheck
lint-c-cppcheck: $(tgts);


undefine ext
undefine tgts_TU_h
undefine tgts_TU_c
undefine tgts_TU
undefine tgts_LIB
undefine tgts_EX
undefine tgts


endif  # include guard
