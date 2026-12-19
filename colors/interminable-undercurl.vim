" Name:         interminable-undercurl
" Description:  Interminable color scheme with undercurl
" Author:       Kevin Locke <kevin@kevinlocke.name>
" Maintainer:   Kevin Locke <kevin@kevinlocke.name>
" Website:      https://github.com/kevinoid/vim-intermintable
" License:      Apache 2.0
" Last Change:  2026 Dec 19

" Load interminable
source <sfile>:p:h/interminable.vim

" Set the name of this variant
let g:colors_name = 'interminable-undercurl'

" Use colored undercurl for spelling.
"
" Background colors are too noisy and often lack sufficient contrast with the
" foreground color, causing text to become unreadable.  Also, undercurl is
" conventional for GUI text editors.
highlight SpellBad gui=undercurl guibg=NONE guisp=#ff5555
highlight SpellCap gui=undercurl guibg=NONE guisp=#5555ff
highlight SpellLocal gui=undercurl guibg=NONE guisp=#00aaaa
highlight SpellRare gui=undercurl guibg=NONE guisp=#ff55ff

" Vim requires additional workarounds for terminal use:
"
" Vim uses cterm=/guisp= with termguicolors, Neovim uses gui=/guisp=
" See https://github.com/vim/vim/issues/6174
"
" Vim uses ctermul= with notermguicolors, Neovim doesn't support ctermul=
" See https://github.com/neovim/neovim/issues/23025
"
" Vim 8.0.1544+ uses ctermfg=/ctermbg= when guibg=/guifg= are both NONE
" See https://github.com/neovim/neovim/issues/8583
"
" Therefore, ctermbg=NONE must be set iff underline is supported, to ensure
" SpellBad has visible styling.  Unfortunately, terminalprops() is filled
" asynchronously, so must be set after startup
function! s:EnableUndercurl(...) abort
    let l:termprops = terminalprops()
    if get(l:termprops, 'undercurl', '') is# 'y'
        highlight SpellBad cterm=undercurl ctermbg=NONE ctermul=Red
        highlight SpellCap cterm=undercurl ctermbg=NONE ctermul=Blue
        highlight SpellLocal cterm=undercurl ctermbg=NONE ctermul=Magenta
        highlight SpellRare cterm=undercurl ctermbg=NONE ctermul=DarkCyan
    elseif get(l:termprops, 'underline_rgb', '') is# 'y'
        highlight SpellBad cterm=underline ctermbg=NONE ctermul=Red
        highlight SpellCap cterm=underline ctermbg=NONE ctermul=Blue
        highlight SpellLocal cterm=underline ctermbg=NONE ctermul=Magenta
        highlight SpellRare cterm=underline ctermbg=NONE ctermul=DarkCyan
    endif
endfunction

if exists('*terminalprops') && !has('nvim')
    " call eagerly in case terminalprops() is already populated
    call s:EnableUndercurl()

    augroup InterminableUndercurl
        autocmd!

        " Remove these autocmds when switching color schemes,
        " to avoid adding undercurl to another color scheme
        autocmd ColorSchemePre * autocmd! InterminableUndercurl

        if exists('##TermResponseAll')
            autocmd TermResponseAll * call s:EnableUndercurl()
        elseif exists('##TermResponse')
            autocmd TermResponse * call s:EnableUndercurl()
        endif
    augroup END
endif
