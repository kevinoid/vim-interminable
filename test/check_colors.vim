#!/usr/bin/env -S vim -es -V1 -X -u NONE -i NONE -S
" Description:  Run check_colors.vim on interminable color scheme
" Author:       Kevin Locke <kevin@kevinlocke.name>
" Maintainer:   Kevin Locke <kevin@kevinlocke.name>
" Website:      https://github.com/kevinoid/vim-intermintable
" License:      Apache 2.0
" Last Change:  2026 Dec 22

silent edit <sfile>:p:h:h/colors/interminable.vim

try
    source $VIMRUNTIME/colors/tools/check_colors.vim
catch
    echomsg v:exception
    cquit
endtry

if !exists('g:err')
    echoerr 'g:err does not exist.  check_colors.vim failed silently?'
    cquit
endif

" check_colors.vim does not use echoerr, so we must set exit code on error
if !empty(g:err.highlight) || !empty(filter(copy(g:err), {k, v -> k !=# "highlight" && v !=# "OK"}))
    cquit
endif

qall!
