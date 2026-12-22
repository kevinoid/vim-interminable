#!/bin/sh
# Regenerate interminable.vim from Vim+Neovim sources

set -Ceu

if [ "$#" -ne 0 ]; then
	echo "Error: Expected 0 arguments, got $#." >&2
	exit 1
fi

script_dir="$(cd "$(dirname "$0")" && pwd)"
colorscheme=${script_dir%/*}/colors/interminable.vim

mytemp=$(mktemp -d)
cd "$mytemp"
mytemp=$(pwd)	# in case $mytemp is relative (because $TMPDIR is relative)
trap 'rm -r "$mytemp"' EXIT

set -x

curl --parallel --silent --show-error \
	--fail --output highlight.c 'https://raw.githubusercontent.com/vim/vim/refs/tags/v9.2.1531/src/highlight.c' \
	--next --fail --output syncolor.vim 'https://raw.githubusercontent.com/vim/vim/refs/tags/v9.2.1531/runtime/syntax/syncolor.vim' \
	--next --fail --output vim.lua 'https://raw.githubusercontent.com/neovim/neovim/refs/tags/v0.13.0/runtime/colors/vim.lua'

# Note: A pipeline would require -o pipefail for error checking
# Use temporary files instead.

"$script_dir"/extract_highlight_c.awk highlight.c >highlight.vim
"$script_dir"/normal_first.awk highlight.vim >highlight-normal.vim
"$script_dir"/cterm_to_gui.awk highlight-normal.vim >highlight-cterm.vim
"$script_dir"/nocombine.awk highlight-cterm.vim >highlight-nocombine.vim

"$script_dir"/extract_syncolor_vim.awk syncolor.vim >syncolor-vim.vim
"$script_dir"/cterm_to_gui.awk syncolor-vim.vim >syncolor-cterm.vim
"$script_dir"/nocombine.awk syncolor-cterm.vim >syncolor-nocombine.vim

"$script_dir"/extract_vim_lua.awk vim.lua >nvim.vim
"$script_dir"/cterm_to_gui.awk nvim.vim >nvim-cterm.vim
"$script_dir"/nocombine.awk -v is_nvim=1 nvim-cterm.vim >nvim-nocombine.vim

cat highlight-nocombine.vim syncolor-nocombine.vim >vim-nocombine.vim
"$script_dir"/comment_existing.awk vim-nocombine.vim nvim-nocombine.vim >nvim-commented.vim

"$script_dir"/combine_colorschemes.awk \
	-v highlight_c=highlight-nocombine.vim \
	-v syncolor_vim=syncolor-nocombine.vim \
	-v vim_lua=nvim-commented.vim \
	"$colorscheme" >interminable.vim
mv -f interminable.vim "$colorscheme"
