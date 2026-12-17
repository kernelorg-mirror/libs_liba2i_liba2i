# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_INSTALL_INCLUDED
MAKEFILE_INSTALL_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/coreutils/install.mk


%/:
	+$(info	$(INFO_)MKDIR		$@)
	+$(INSTALL_DIR) $@


.PHONY: install-everything
install-everything: install-dev install-lib install-man;

.PHONY: install
install: install-dev install-lib-shared install-man;


endif  # include guard
