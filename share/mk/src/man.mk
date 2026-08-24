# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_SRC_MAN_INCLUDED
MAKEFILE_SRC_MAN_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/coreutils/sort.mk
include $(MAKEFILEDIR)/configure/build-depends/findutils/find.mk
include $(MAKEFILEDIR)/configure/build-depends/findutils/xargs.mk
include $(MAKEFILEDIR)/configure/build-depends/grep/grep.mk
include $(MAKEFILEDIR)/configure/build-depends/sed/sed.mk
include $(MAKEFILEDIR)/configure/directory_variables/src.mk


MANEXT ::= (\.[[:digit:]]([[:alpha:]][[:alnum:]]*)?\>|\.man)+(\.man|\.in)*$


MANPAGES ::= $(shell $(FIND) $(MANDIR)/* -type f \
		| $(GREP) -E '$(MANEXT)' \
		| $(SORT) \
		| $(SED) 's,:,\\:,g')


$(foreach s, $(MANSECTIONS),                                                  \
	$(eval MAN$(s)PAGES ::=                                               \
		$(filter $(MAN$(s)DIR)/%,                                     \
			$(filter %.$(s),                                      \
				$(MANPAGES)))))


NONSO ::= $(shell $(FIND) $(MANDIR)/* -type f \
		| $(GREP) -E '$(MANEXT)' \
		| $(XARGS) $(GREP) -l -e '^\.TH ' -e '^\.Dt ' \
		| $(SORT) \
		| $(SED) 's,:,\\:,g')
SO_MAN ::= $(filter-out $(NONSO), $(MANPAGES))


endif  # include guard
