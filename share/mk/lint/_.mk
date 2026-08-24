# Copyright, the authors of liba2i
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_LINT_INCLUDED
MAKEFILE_LINT_INCLUDED ::= 1


.PHONY: lint
lint: lint-c lint-man;


endif  # include guard
