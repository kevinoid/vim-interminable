#!/usr/bin/env -S vim -es -V1 -X -u NONE -i NONE -S
" Description:  Basic tests for interminable
" Author:       Kevin Locke <kevin@kevinlocke.name>
" Maintainer:   Kevin Locke <kevin@kevinlocke.name>
" Website:      https://github.com/kevinoid/vim-intermintable
" License:      Apache 2.0
" Last Change:  2026 Dec 22

" Add the parent directory to runtimepath to find the colorscheme
let &runtimepath .= ',' . escape(expand('<sfile>:p:h:h'), '\,')

function! s:Check(name, bg) abort
    let l:ctx = printf('%s &bg=%s', a:name, a:bg)

    let &background = a:bg

    try
        execute 'colorscheme' a:name
    catch
        echomsg l:ctx . ': ' . v:exception
        cquit
    endtry

    if get(g:, 'colors_name', '') isnot# a:name
        echoerr l:ctx . ': g:colors_name is not ' . a:name
    endif

    for l:group in ['Comment', 'String', 'Function', 'Visual', 'Search', 'ErrorMsg']
        let l:id = synIDtrans(hlID(l:group))
        if l:id is# 0
            echoerr l:ctx . ': group ' . l:group . ' does not exist'
        elseif l:group is# 'Comment'
            " Check for color change with &background
            let l:hlfg = synIDattr(l:id, 'fg', 'gui')
            let l:expect = a:bg is# 'dark' ? '#55ffff' : '#0000aa'
            if l:hlfg isnot# l:expect
                let l:errmsg = ' expected fg=' . l:expect . ' got fg=' . l:hlfg
                echoerr l:ctx . ': ' . l:group . l:errmsg
            endif
        " stack elseif to workaround line length in compatible mode
        elseif synIDattr(l:id, 'fg', 'gui') isnot# ''       " has fg
        elseif synIDattr(l:id, 'bg', 'gui') isnot# ''       " has bg
        elseif synIDattr(l:id, 'reverse', 'gui') isnot# ''  " has reverse
        else
            echoerr l:ctx . ': group ' . l:group . ' has no fg/bg/reverse'
        endif
    endfor
endfunction

for s:name in ['interminable', 'interminable-undercurl']
    for s:bg in ['dark', 'light']
        call s:Check(s:name, s:bg)

        " Reset highlight between tests for isolation
        highlight clear
        unlet! g:colors_name
    endfor
endfor

qall!
