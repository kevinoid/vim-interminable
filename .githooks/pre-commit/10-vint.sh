#!/bin/sh
# Lint changed .vim files with vint

set -Ceu

if ! command -v vint >/dev/null; then
	echo 'Warning: vint is not installed.  Linting skipped.' >&2
	exit 0
fi

git diff -z --cached --name-only --diff-filter=AM |
	grep -z '\.vim\?$' |
	xargs -0r vint -s --
