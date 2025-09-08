# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_LINT_MAN_SO_INCLUDED
MAKEFILE_LINT_MAN_SO_INCLUDED := 1


include $(MAKEFILEDIR)/build/man/man.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/cut.mk
include $(MAKEFILEDIR)/configure/build-depends/findutils/find.mk
include $(MAKEFILEDIR)/configure/build-depends/findutils/xargs.mk
include $(MAKEFILEDIR)/configure/build-depends/grep/grep.mk


ext := .lint-man.so.touch

tgts := $(patsubst %, %$(ext), $(_SO_MAN))


_LINT_man_so := $(tgts)


$(_LINT_man_so): %.lint-man.so.touch: % $(MK) | $$(@D)/
	$(info	$(INFO_)FIND		$@)
	$(GREP) '^\.so ' <$< \
	| $(CUT) -f2 -d' ' \
	| $(XARGS) -I {} $(FIND) '$(MANDIR)/{}' \
	>$@


.PHONY: lint-man-so
lint-man-so: $(_LINT_man_so);


undefine ext
undefine tgts


endif  # include guard
