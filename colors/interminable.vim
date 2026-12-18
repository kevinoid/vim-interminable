" Name:         interminable
" Description:  Interminable color scheme
" Author:       Kevin Locke <kevin@kevinlocke.name>
" Maintainer:   Kevin Locke <kevin@kevinlocke.name>
" Website:      https://github.com/kevinoid/vim-intermintable
" License:      Code from highlight.c is VIM, the rest is Apache 2.0
" Last Change:  2026 Dec 16
"
" The interminable color scheme attempts to faithfully reproduce the
" default Vim terminal color scheme in GUI mode (for GVim and
" termguicolors).

" Clear any previous highlighting
highlight clear

" Restore the default syntax-group colors from syncolor.vim
if exists('syntax_on')
    syntax reset
endif

" Define the name of this color scheme
let g:colors_name = 'interminable'

" === BEGIN code from Vim src/highlight.c ===
" === END code from Vim src/highlight.c ===
"
" === BEGIN code from Vim runtime/syntax/syncolor.vim ===
" === END code from Vim runtime/syntax/syncolor.vim ===

if has('nvim')
    " === BEGIN code from Neovim runtime/colors/vim.lua ===
    " === END code from Neovim runtime/colors/vim.lua ===
endif
