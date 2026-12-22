" Name:         interminable
" Description:  Interminable color scheme
" Author:       Kevin Locke <kevin@kevinlocke.name>
" Maintainer:   Kevin Locke <kevin@kevinlocke.name>
" Website:      https://github.com/kevinoid/vim-intermintable
" License:      Code from highlight.c is VIM, the rest is Apache 2.0
" Last Change:  2026 Dec 22
"
" The interminable color scheme attempts to faithfully reproduce the
" default Vim terminal color scheme in GUI mode (for GVim and
" termguicolors).
"
" Note: Does not check &t_Co >= 16, since it only uses 16 colors.

" Clear any previous highlighting
highlight clear

" Restore the default syntax-group colors from syncolor.vim
if exists('syntax_on')
    syntax reset
endif

" Define the name of this color scheme
let g:colors_name = 'interminable'

" === BEGIN code from Vim src/highlight.c ===
highlight Normal term=NONE cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=NONE guifg=NONE guisp=NONE
highlight ErrorMsg term=standout cterm=NONE ctermbg=DarkRed ctermfg=White gui=NONE guibg=#aa0000 guifg=#ffffff guisp=NONE
highlight IncSearch term=reverse,bold,underline cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight ModeMsg term=bold cterm=bold,nocombine ctermbg=NONE ctermfg=NONE gui=bold,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight NonText term=bold cterm=NONE ctermbg=NONE ctermfg=Blue gui=NONE guibg=NONE guifg=#5555ff guisp=NONE
highlight StatusLine term=reverse,bold cterm=reverse,bold,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,bold,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight StatusLineNC term=reverse cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight! link EndOfBuffer NonText
highlight VertSplit term=reverse cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight! link VertSplitNC VertSplit
if has('clipboard')
    highlight VisualNOS term=underline,bold cterm=underline,bold,nocombine ctermbg=NONE ctermfg=NONE gui=underline,bold,nocombine guibg=NONE guifg=NONE guisp=NONE
endif
if has('diff')
    highlight DiffText term=reverse cterm=bold,nocombine ctermbg=Red ctermfg=Black gui=bold,nocombine guibg=#ff5555 guifg=#000000 guisp=NONE
    highlight! link DiffTextAdd DiffText
endif
highlight PmenuSbar term=NONE cterm=NONE ctermbg=Grey ctermfg=NONE gui=NONE guibg=#a8a8a8 guifg=NONE guisp=NONE
highlight TabLineSel term=bold cterm=bold,nocombine ctermbg=NONE ctermfg=NONE gui=bold,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight TabLineFill term=reverse cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight! link TabPanel TabLine
highlight! link TabPanelSel TabLineSel
highlight! link TabPanelFill TabLineFill
if has('gui')
    highlight Cursor term=NONE cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=fg guifg=bg guisp=NONE
    highlight lCursor term=NONE cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=fg guifg=bg guisp=NONE
endif
if has('gui_win32')
    highlight TitleBar term=NONE cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=bg guifg=fg guisp=NONE
    highlight TitleBarNC term=NONE cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=NONE guifg=NONE guisp=NONE
endif
highlight! link QuickFixLine Search
highlight! link CursorLineSign SignColumn
highlight! link CursorLineFold FoldColumn
highlight! link CurSearch Search
highlight! link PmenuKind Pmenu
highlight! link PmenuKindSel PmenuSel
highlight! link PmenuMatch Pmenu
highlight! link PmenuMatchSel PmenuSel
highlight! link PmenuExtra Pmenu
highlight! link PmenuExtraSel PmenuSel
highlight! link PmenuBorder Pmenu
highlight! link PopupSelected PmenuSel
highlight! link Popup Pmenu
highlight! link PopupBorder Pmenu
highlight! link PopupTitle Pmenu
highlight! link MessageWindow WarningMsg
highlight! link PopupNotification WarningMsg
highlight! link PreInsert Added
if &background is# 'light'
    highlight Directory term=bold cterm=NONE ctermbg=NONE ctermfg=DarkBlue gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
    highlight LineNr term=NONE cterm=NONE ctermbg=NONE ctermfg=Brown gui=NONE guibg=NONE guifg=#aa5500 guisp=NONE
    highlight CursorLineNr term=bold cterm=underline,nocombine ctermbg=NONE ctermfg=Brown gui=underline,nocombine guibg=NONE guifg=#aa5500 guisp=NONE
    highlight MoreMsg term=bold cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
    highlight Question term=standout cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
    highlight Search term=reverse cterm=NONE ctermbg=Yellow ctermfg=NONE gui=NONE guibg=#ffff55 guifg=NONE guisp=NONE
    if has('spell')
        highlight SpellBad term=reverse cterm=NONE ctermbg=LightRed ctermfg=NONE gui=NONE guibg=#ffd7d7 guifg=NONE guisp=NONE
        highlight SpellCap term=reverse cterm=NONE ctermbg=LightBlue ctermfg=NONE gui=NONE guibg=#5fd7ff guifg=NONE guisp=NONE
        highlight SpellRare term=reverse cterm=NONE ctermbg=LightMagenta ctermfg=NONE gui=NONE guibg=#ffd7ff guifg=NONE guisp=NONE
        highlight SpellLocal term=underline cterm=NONE ctermbg=Cyan ctermfg=NONE gui=NONE guibg=#55ffff guifg=NONE guisp=NONE
    endif
    highlight PmenuThumb term=reverse cterm=NONE ctermbg=Black ctermfg=NONE gui=NONE guibg=#000000 guifg=NONE guisp=NONE
    highlight PmenuShadow term=NONE cterm=NONE ctermbg=Black ctermfg=DarkGrey gui=NONE guibg=#000000 guifg=#6c6c6c guisp=NONE
    highlight Pmenu term=reverse cterm=NONE ctermbg=LightMagenta ctermfg=Black gui=NONE guibg=#ffd7ff guifg=#000000 guisp=NONE
    highlight PmenuSel term=underline cterm=NONE ctermbg=LightGrey ctermfg=Black gui=NONE guibg=#aaaaaa guifg=#000000 guisp=NONE
    highlight SpecialKey term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkBlue gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
    highlight Title term=bold cterm=NONE ctermbg=NONE ctermfg=DarkMagenta gui=NONE guibg=NONE guifg=#aa00aa guisp=NONE
    highlight WarningMsg term=standout cterm=NONE ctermbg=NONE ctermfg=DarkRed gui=NONE guibg=NONE guifg=#aa0000 guisp=NONE
    highlight WildMenu term=underline cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
    if has('folding')
        highlight Folded term=standout cterm=NONE ctermbg=Grey ctermfg=DarkBlue gui=NONE guibg=#a8a8a8 guifg=#0000aa guisp=NONE
        highlight FoldColumn term=standout cterm=NONE ctermbg=Grey ctermfg=DarkBlue gui=NONE guibg=#a8a8a8 guifg=#0000aa guisp=NONE
    endif
    if has('signs')
        highlight SignColumn term=standout cterm=NONE ctermbg=Grey ctermfg=DarkBlue gui=NONE guibg=#a8a8a8 guifg=#0000aa guisp=NONE
    endif
    highlight Visual term=NONE cterm=NONE ctermbg=Grey ctermfg=Black gui=NONE guibg=#a8a8a8 guifg=#000000 guisp=NONE
    if has('diff')
        highlight DiffAdd term=bold cterm=NONE ctermbg=LightBlue ctermfg=Black gui=NONE guibg=#5fd7ff guifg=#000000 guisp=NONE
        highlight DiffChange term=bold cterm=NONE ctermbg=LightMagenta ctermfg=Black gui=NONE guibg=#ffd7ff guifg=#000000 guisp=NONE
        highlight DiffDelete term=bold cterm=NONE ctermbg=LightCyan ctermfg=Blue gui=NONE guibg=#afffff guifg=#5555ff guisp=NONE
    endif
    highlight TabLine term=underline cterm=underline,nocombine ctermbg=LightGrey ctermfg=black gui=underline,nocombine guibg=#aaaaaa guifg=#000000 guisp=NONE
    if has('syn_hl')
        highlight CursorColumn term=reverse cterm=NONE ctermbg=LightGrey ctermfg=NONE gui=NONE guibg=#aaaaaa guifg=NONE guisp=NONE
        highlight CursorLine term=underline cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
        highlight ColorColumn term=reverse cterm=NONE ctermbg=LightRed ctermfg=NONE gui=NONE guibg=#ffd7d7 guifg=NONE guisp=NONE
    endif
    if has('conceal')
        highlight Conceal term=NONE cterm=NONE ctermbg=DarkGrey ctermfg=LightGrey gui=NONE guibg=#6c6c6c guifg=#aaaaaa guisp=NONE
    endif
    highlight MatchParen term=reverse cterm=NONE ctermbg=Cyan ctermfg=NONE gui=NONE guibg=#55ffff guifg=NONE guisp=NONE
    if has('terminal')
        highlight StatusLineTerm term=reverse,bold cterm=bold,nocombine ctermbg=DarkGreen ctermfg=White gui=bold,nocombine guibg=#00aa00 guifg=#ffffff guisp=NONE
        highlight StatusLineTermNC term=reverse cterm=NONE ctermbg=DarkGreen ctermfg=White gui=NONE guibg=#00aa00 guifg=#ffffff guisp=NONE
    endif
    if has('menu')
        highlight ToolbarLine term=underline cterm=NONE ctermbg=LightGrey ctermfg=NONE gui=NONE guibg=#aaaaaa guifg=NONE guisp=NONE
        highlight ToolbarButton term=NONE cterm=bold,nocombine ctermbg=DarkGrey ctermfg=White gui=bold,nocombine guibg=#6c6c6c guifg=#ffffff guisp=NONE
    endif
else
    highlight Directory term=bold cterm=NONE ctermbg=NONE ctermfg=LightCyan gui=NONE guibg=NONE guifg=#afffff guisp=NONE
    highlight LineNr term=NONE cterm=NONE ctermbg=NONE ctermfg=Yellow gui=NONE guibg=NONE guifg=#ffff55 guisp=NONE
    highlight CursorLineNr term=bold cterm=underline,nocombine ctermbg=NONE ctermfg=Yellow gui=underline,nocombine guibg=NONE guifg=#ffff55 guisp=NONE
    highlight MoreMsg term=bold cterm=NONE ctermbg=NONE ctermfg=LightGreen gui=NONE guibg=NONE guifg=#87ffaf guisp=NONE
    highlight Question term=standout cterm=NONE ctermbg=NONE ctermfg=LightGreen gui=NONE guibg=NONE guifg=#87ffaf guisp=NONE
    highlight Search term=reverse cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
    highlight SpecialKey term=NONE cterm=NONE ctermbg=NONE ctermfg=LightBlue gui=NONE guibg=NONE guifg=#5fd7ff guisp=NONE
    if has('spell')
        highlight SpellBad term=reverse cterm=NONE ctermbg=Red ctermfg=NONE gui=NONE guibg=#ff5555 guifg=NONE guisp=NONE
        highlight SpellCap term=reverse cterm=NONE ctermbg=Blue ctermfg=NONE gui=NONE guibg=#5555ff guifg=NONE guisp=NONE
        highlight SpellRare term=reverse cterm=NONE ctermbg=Magenta ctermfg=NONE gui=NONE guibg=#ff55ff guifg=NONE guisp=NONE
        highlight SpellLocal term=underline cterm=NONE ctermbg=Cyan ctermfg=NONE gui=NONE guibg=#55ffff guifg=NONE guisp=NONE
    endif
    highlight PmenuThumb term=reverse cterm=NONE ctermbg=White ctermfg=NONE gui=NONE guibg=#ffffff guifg=NONE guisp=NONE
    highlight PmenuShadow term=NONE cterm=NONE ctermbg=Black ctermfg=DarkGrey gui=NONE guibg=#000000 guifg=#6c6c6c guisp=NONE
    highlight Pmenu term=reverse cterm=NONE ctermbg=Magenta ctermfg=Black gui=NONE guibg=#ff55ff guifg=#000000 guisp=NONE
    highlight PmenuSel term=underline cterm=NONE ctermbg=Black ctermfg=DarkGrey gui=NONE guibg=#000000 guifg=#6c6c6c guisp=NONE
    highlight Title term=bold cterm=NONE ctermbg=NONE ctermfg=LightMagenta gui=NONE guibg=NONE guifg=#ffd7ff guisp=NONE
    highlight WarningMsg term=standout cterm=NONE ctermbg=NONE ctermfg=LightRed gui=NONE guibg=NONE guifg=#ffd7d7 guisp=NONE
    highlight WildMenu term=underline cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
    if has('folding')
        highlight Folded term=standout cterm=NONE ctermbg=DarkGrey ctermfg=Cyan gui=NONE guibg=#6c6c6c guifg=#55ffff guisp=NONE
        highlight FoldColumn term=standout cterm=NONE ctermbg=DarkGrey ctermfg=Cyan gui=NONE guibg=#6c6c6c guifg=#55ffff guisp=NONE
    endif
    if has('signs')
        highlight SignColumn term=standout cterm=NONE ctermbg=DarkGrey ctermfg=Cyan gui=NONE guibg=#6c6c6c guifg=#55ffff guisp=NONE
    endif
    highlight Visual term=NONE cterm=NONE ctermbg=Grey ctermfg=Black gui=NONE guibg=#a8a8a8 guifg=#000000 guisp=NONE
    if has('diff')
        highlight DiffAdd term=bold cterm=NONE ctermbg=DarkBlue ctermfg=NONE gui=NONE guibg=#0000aa guifg=NONE guisp=NONE
        highlight DiffChange term=bold cterm=NONE ctermbg=DarkMagenta ctermfg=NONE gui=NONE guibg=#aa00aa guifg=NONE guisp=NONE
        highlight DiffDelete term=bold cterm=NONE ctermbg=DarkCyan ctermfg=Blue gui=NONE guibg=#00aaaa guifg=#5555ff guisp=NONE
    endif
    highlight TabLine term=underline cterm=underline,nocombine ctermbg=DarkGrey ctermfg=white gui=underline,nocombine guibg=#6c6c6c guifg=#ffffff guisp=NONE
    if has('syn_hl')
        highlight CursorColumn term=reverse cterm=NONE ctermbg=DarkGrey ctermfg=NONE gui=NONE guibg=#6c6c6c guifg=NONE guisp=NONE
        highlight CursorLine term=underline cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
        highlight ColorColumn term=reverse cterm=NONE ctermbg=DarkRed ctermfg=NONE gui=NONE guibg=#aa0000 guifg=NONE guisp=NONE
    endif
    highlight MatchParen term=reverse cterm=NONE ctermbg=DarkCyan ctermfg=NONE gui=NONE guibg=#00aaaa guifg=NONE guisp=NONE
    if has('conceal')
        highlight Conceal term=NONE cterm=NONE ctermbg=DarkGrey ctermfg=LightGrey gui=NONE guibg=#6c6c6c guifg=#aaaaaa guisp=NONE
    endif
    if has('terminal')
        highlight StatusLineTerm term=reverse,bold cterm=bold,nocombine ctermbg=LightGreen ctermfg=Black gui=bold,nocombine guibg=#87ffaf guifg=#000000 guisp=NONE
        highlight StatusLineTermNC term=reverse cterm=NONE ctermbg=LightGreen ctermfg=Black gui=NONE guibg=#87ffaf guifg=#000000 guisp=NONE
    endif
    if has('menu')
        highlight ToolbarLine term=underline cterm=NONE ctermbg=DarkGrey ctermfg=NONE gui=NONE guibg=#6c6c6c guifg=NONE guisp=NONE
        highlight ToolbarButton term=NONE cterm=bold,nocombine ctermbg=LightGrey ctermfg=Black gui=bold,nocombine guibg=#aaaaaa guifg=#000000 guisp=NONE
    endif
endif
" === END code from Vim src/highlight.c ===
"
" === BEGIN code from Vim runtime/syntax/syncolor.vim ===
if &background is# 'dark'
    highlight Comment term=bold cterm=NONE ctermbg=NONE ctermfg=Cyan gui=NONE guibg=NONE guifg=#55ffff guisp=NONE
    highlight Constant term=NONE cterm=NONE ctermbg=NONE ctermfg=Magenta gui=NONE guibg=NONE guifg=#ff55ff guisp=NONE
    highlight Special term=NONE cterm=NONE ctermbg=NONE ctermfg=LightRed gui=NONE guibg=NONE guifg=#ffd7d7 guisp=NONE
    highlight Identifier term=NONE cterm=bold,nocombine ctermbg=NONE ctermfg=Cyan gui=bold,nocombine guibg=NONE guifg=#55ffff guisp=NONE
    highlight Statement term=NONE cterm=NONE ctermbg=NONE ctermfg=Yellow gui=NONE guibg=NONE guifg=#ffff55 guisp=NONE
    highlight PreProc term=NONE cterm=NONE ctermbg=NONE ctermfg=LightBlue gui=NONE guibg=NONE guifg=#5fd7ff guisp=NONE
    highlight Type term=NONE cterm=NONE ctermbg=NONE ctermfg=LightGreen gui=NONE guibg=NONE guifg=#87ffaf guisp=NONE
    highlight Underlined term=NONE cterm=underline,nocombine ctermbg=NONE ctermfg=LightBlue gui=underline,nocombine guibg=NONE guifg=#5fd7ff guisp=NONE
    highlight Ignore term=NONE cterm=NONE ctermbg=NONE ctermfg=black gui=NONE guibg=NONE guifg=#000000 guisp=NONE
    highlight Added term=NONE cterm=NONE ctermbg=NONE ctermfg=Green gui=NONE guibg=NONE guifg=#55ff55 guisp=NONE
    highlight Changed term=NONE cterm=NONE ctermbg=NONE ctermfg=Blue gui=NONE guibg=NONE guifg=#5555ff guisp=NONE
    highlight Removed term=NONE cterm=NONE ctermbg=NONE ctermfg=Red gui=NONE guibg=NONE guifg=#ff5555 guisp=NONE
else
    highlight Comment term=bold cterm=NONE ctermbg=NONE ctermfg=DarkBlue gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
    highlight Constant term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkRed gui=NONE guibg=NONE guifg=#aa0000 guisp=NONE
    highlight Special term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkMagenta gui=NONE guibg=NONE guifg=#aa00aa guisp=NONE
    highlight Identifier term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkCyan gui=NONE guibg=NONE guifg=#00aaaa guisp=NONE
    highlight Statement term=NONE cterm=NONE ctermbg=NONE ctermfg=Brown gui=NONE guibg=NONE guifg=#aa5500 guisp=NONE
    highlight PreProc term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkMagenta gui=NONE guibg=NONE guifg=#aa00aa guisp=NONE
    highlight Type term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
    highlight Underlined term=NONE cterm=underline,nocombine ctermbg=NONE ctermfg=DarkMagenta gui=underline,nocombine guibg=NONE guifg=#aa00aa guisp=NONE
    highlight Ignore term=NONE cterm=NONE ctermbg=NONE ctermfg=white gui=NONE guibg=NONE guifg=#ffffff guisp=NONE
    highlight Added term=NONE cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
    highlight Changed term=NONE cterm=NONE ctermbg=NONE ctermfg=Blue gui=NONE guibg=NONE guifg=#5555ff guisp=NONE
    highlight Removed term=NONE cterm=NONE ctermbg=NONE ctermfg=Red gui=NONE guibg=NONE guifg=#ff5555 guisp=NONE
endif
highlight Error term=reverse cterm=NONE ctermbg=Red ctermfg=White gui=NONE guibg=#ff5555 guifg=#ffffff guisp=NONE
highlight Todo term=standout cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
highlight Bold term=bold cterm=bold,nocombine ctermbg=NONE ctermfg=NONE gui=bold,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight Italic term=italic cterm=italic,nocombine ctermbg=NONE ctermfg=NONE gui=italic,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight BoldItalic term=bold,italic cterm=bold,italic,nocombine ctermbg=NONE ctermfg=NONE gui=bold,italic,nocombine guibg=NONE guifg=NONE guisp=NONE
highlight! link String Constant
highlight! link Character Constant
highlight! link Number Constant
highlight! link Boolean Constant
highlight! link Regexp Constant
highlight! link Float Number
highlight! link Function Identifier
highlight! link Conditional Statement
highlight! link Repeat Statement
highlight! link Label Statement
highlight! link Operator Statement
highlight! link Keyword Statement
highlight! link Exception Statement
highlight! link Include PreProc
highlight! link Define PreProc
highlight! link Macro PreProc
highlight! link PreCondit PreProc
highlight! link StorageClass Type
highlight! link Structure Type
highlight! link Typedef Type
highlight! link Tag Special
highlight! link SpecialChar Special
highlight! link Delimiter Special
highlight! link SpecialComment Special
highlight! link Debug Special
" === END code from Vim runtime/syntax/syncolor.vim ===

" === BEGIN code from Vim runtime/pack/dist/opt/termdebug/plugin/termdebug.vim ===
if &background is# 'light'
    highlight debugPC term=reverse cterm=NONE ctermbg=LightBlue ctermfg=NONE gui=NONE guibg=#5fd7ff guifg=NONE guisp=NONE
else
    highlight debugPC term=reverse cterm=NONE ctermbg=DarkBlue ctermfg=NONE gui=NONE guibg=#0000aa guifg=NONE guisp=NONE
endif
highlight debugBreakpoint term=reverse cterm=NONE ctermbg=Red ctermfg=NONE gui=NONE guibg=#ff5555 guifg=NONE guisp=NONE
highlight debugBreakpointDisabled term=reverse cterm=NONE ctermbg=Gray ctermfg=NONE gui=NONE guibg=#a8a8a8 guifg=NONE guisp=NONE
" === END code from Vim runtime/pack/dist/opt/termdebug/plugin/termdebug.vim ===

if has('nvim')
    " === BEGIN code from Neovim runtime/colors/vim.lua ===
    "highlight clear Normal
    "highlight Conceal  cterm=NONE ctermbg=DarkGrey ctermfg=LightGrey gui=NONE guibg=#6c6c6c guifg=#aaaaaa guisp=NONE
    "highlight clear Cursor
    "highlight clear lCursor
    "highlight DiffText  cterm=bold,nocombine ctermbg=Red ctermfg=NONE gui=bold,nocombine guibg=#ff5555 guifg=NONE guisp=NONE
    "highlight ErrorMsg  cterm=NONE ctermbg=DarkRed ctermfg=White gui=NONE guibg=#aa0000 guifg=#ffffff guisp=NONE
    "highlight IncSearch  cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
    "highlight ModeMsg  cterm=bold,nocombine ctermbg=NONE ctermfg=NONE gui=bold,nocombine guibg=NONE guifg=NONE guisp=NONE
    "highlight NonText  cterm=NONE ctermbg=NONE ctermfg=Blue gui=NONE guibg=NONE guifg=#5555ff guisp=NONE
    "highlight PmenuSbar  cterm=NONE ctermbg=Grey ctermfg=NONE gui=NONE guibg=#a8a8a8 guifg=NONE guisp=NONE
    "highlight StatusLine  cterm=reverse,bold,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,bold,nocombine guibg=NONE guifg=NONE guisp=NONE
    "highlight StatusLineNC  cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
    "highlight TabLineFill  cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
    "highlight TabLineSel  cterm=nocombine,bold ctermbg=NONE ctermfg=NONE gui=nocombine,bold guibg=NONE guifg=NONE guisp=NONE
    highlight TermCursor  cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight WinBar  cterm=bold,nocombine ctermbg=NONE ctermfg=NONE gui=bold,nocombine guibg=NONE guifg=NONE guisp=NONE
    "highlight WildMenu  cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
    "highlight! link VertSplit Normal
    highlight! link WinSeparator VertSplit
    highlight! link WinBarNC WinBar
    "highlight! link DiffTextAdd DiffText
    "highlight! link EndOfBuffer NonText
    highlight! link LineNrAbove LineNr
    highlight! link LineNrBelow LineNr
    "highlight! link QuickFixLine Search
    "highlight! link CursorLineSign SignColumn
    "highlight! link CursorLineFold FoldColumn
    "highlight! link CurSearch Search
    "highlight! link PmenuKind Pmenu
    "highlight! link PmenuKindSel PmenuSel
    "highlight! link PmenuMatch Pmenu
    "highlight! link PmenuMatchSel PmenuSel
    "highlight! link PmenuExtra Pmenu
    "highlight! link PmenuExtraSel PmenuSel
    "highlight! link PreInsert Added
    highlight clear ComplMatchIns
    highlight! link ComplHint NonText
    highlight! link ComplHintMore MoreMsg
    highlight! link Substitute Search
    highlight! link Whitespace NonText
    highlight! link MsgSeparator StatusLine
    highlight! link NormalFloat Pmenu
    highlight! link FloatBorder WinSeparator
    highlight! link FloatTitle Title
    highlight! link FloatFooter Title
    highlight FloatShadow  cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=Black guifg=NONE guisp=NONE blend=80
    highlight FloatShadowThrough  cterm=NONE ctermbg=NONE ctermfg=NONE gui=NONE guibg=Black guifg=NONE guisp=NONE blend=100
    highlight RedrawDebugNormal  cterm=reverse,nocombine ctermbg=NONE ctermfg=NONE gui=reverse,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight RedrawDebugClear  cterm=NONE ctermbg=Yellow ctermfg=NONE gui=NONE guibg=#ffff55 guifg=NONE guisp=NONE
    highlight RedrawDebugComposed  cterm=NONE ctermbg=Green ctermfg=NONE gui=NONE guibg=#55ff55 guifg=NONE guisp=NONE
    highlight RedrawDebugRecompose  cterm=NONE ctermbg=Red ctermfg=NONE gui=NONE guibg=#ff5555 guifg=NONE guisp=NONE
    "highlight Error  cterm=NONE ctermbg=Red ctermfg=White gui=NONE guibg=#ff5555 guifg=#ffffff guisp=NONE
    "highlight Todo  cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
    "highlight! link String Constant
    "highlight! link Character Constant
    "highlight! link Number Constant
    "highlight! link Boolean Constant
    "highlight! link Float Number
    "highlight! link Function Identifier
    "highlight! link Conditional Statement
    "highlight! link Repeat Statement
    "highlight! link Label Statement
    "highlight! link Operator Statement
    "highlight! link Keyword Statement
    "highlight! link Exception Statement
    "highlight! link Include PreProc
    "highlight! link Define PreProc
    "highlight! link Macro PreProc
    "highlight! link PreCondit PreProc
    "highlight! link StorageClass Type
    "highlight! link Structure Type
    "highlight! link Typedef Type
    "highlight! link Tag Special
    "highlight! link SpecialChar Special
    "highlight! link Delimiter Special
    "highlight! link SpecialComment Special
    "highlight! link Debug Special
    highlight DiagnosticError  cterm=NONE ctermbg=NONE ctermfg=1 gui=NONE guibg=NONE guifg=#aa0000 guisp=NONE
    highlight DiagnosticWarn  cterm=NONE ctermbg=NONE ctermfg=3 gui=NONE guibg=NONE guifg=#aa5500 guisp=NONE
    highlight DiagnosticInfo  cterm=NONE ctermbg=NONE ctermfg=4 gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
    highlight DiagnosticHint  cterm=NONE ctermbg=NONE ctermfg=7 gui=NONE guibg=NONE guifg=#aaaaaa guisp=NONE
    highlight DiagnosticOk  cterm=NONE ctermbg=NONE ctermfg=10 gui=NONE guibg=NONE guifg=#55ff55 guisp=NONE
    highlight DiagnosticUnderlineError  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight DiagnosticUnderlineWarn  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight DiagnosticUnderlineInfo  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight DiagnosticUnderlineHint  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight DiagnosticUnderlineOk  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight! link DiagnosticVirtualTextError DiagnosticError
    highlight! link DiagnosticVirtualTextWarn DiagnosticWarn
    highlight! link DiagnosticVirtualTextInfo DiagnosticInfo
    highlight! link DiagnosticVirtualTextHint DiagnosticHint
    highlight! link DiagnosticVirtualTextOk DiagnosticOk
    highlight! link DiagnosticFloatingError DiagnosticError
    highlight! link DiagnosticFloatingWarn DiagnosticWarn
    highlight! link DiagnosticFloatingInfo DiagnosticInfo
    highlight! link DiagnosticFloatingHint DiagnosticHint
    highlight! link DiagnosticFloatingOk DiagnosticOk
    highlight! link DiagnosticSignError DiagnosticError
    highlight! link DiagnosticSignWarn DiagnosticWarn
    highlight! link DiagnosticSignInfo DiagnosticInfo
    highlight! link DiagnosticSignHint DiagnosticHint
    highlight! link DiagnosticSignOk DiagnosticOk
    highlight DiagnosticDeprecated  cterm=strikethrough,nocombine ctermbg=NONE ctermfg=NONE gui=strikethrough,nocombine guibg=NONE guifg=NONE guisp=NONE
    highlight! link DiagnosticUnnecessary Comment
    highlight! link LspInlayHint NonText
    highlight! link SnippetTabstop Visual
    highlight! link SnippetTabstopActive SnippetTabstop
    " Text
    highlight! link @markup.raw Comment
    highlight! link @markup.link Identifier
    highlight! link @markup.heading Title
    highlight! link @markup.link.url Underlined
    highlight! link @markup.underline Underlined
    highlight! link @comment.todo Todo
    " Miscs
    highlight! link @comment Comment
    highlight! link @punctuation Delimiter
    " Constants
    highlight! link @constant Constant
    highlight! link @constant.builtin Special
    highlight! link @constant.macro Define
    highlight! link @keyword.directive Define
    highlight! link @string String
    highlight! link @string.escape SpecialChar
    highlight! link @string.special SpecialChar
    highlight! link @character Character
    highlight! link @character.special SpecialChar
    highlight! link @number Number
    highlight! link @boolean Boolean
    highlight! link @number.float Float
    " Functions
    highlight! link @function Function
    highlight! link @function.builtin Special
    highlight! link @function.macro Macro
    highlight! link @function.method Function
    highlight! link @variable.parameter Identifier
    highlight! link @variable.parameter.builtin Special
    highlight! link @variable.member Identifier
    highlight! link @property Identifier
    highlight! link @attribute Macro
    highlight! link @attribute.builtin Special
    highlight! link @constructor Special
    " Keywords
    highlight! link @keyword.conditional Conditional
    highlight! link @keyword.repeat Repeat
    highlight! link @keyword.type Structure
    highlight! link @label Label
    highlight! link @operator Operator
    highlight! link @keyword Keyword
    highlight! link @keyword.exception Exception
    highlight! link @variable Identifier
    highlight! link @type Type
    highlight! link @type.definition Typedef
    highlight! link @module Identifier
    highlight! link @keyword.import Include
    highlight! link @keyword.directive PreProc
    highlight! link @keyword.debug Debug
    highlight! link @tag Tag
    highlight! link @tag.builtin Special
    " LSP semantic tokens
    highlight! link @lsp.type.class Structure
    highlight! link @lsp.type.comment Comment
    highlight! link @lsp.type.decorator Function
    highlight! link @lsp.type.enum Structure
    highlight! link @lsp.type.enumMember Constant
    highlight! link @lsp.type.function Function
    highlight! link @lsp.type.interface Structure
    highlight! link @lsp.type.macro Macro
    highlight! link @lsp.type.method Function
    highlight! link @lsp.type.namespace Structure
    highlight! link @lsp.type.parameter Identifier
    highlight! link @lsp.type.property Identifier
    highlight! link @lsp.type.struct Structure
    highlight! link @lsp.type.type Type
    highlight! link @lsp.type.typeParameter TypeDef
    highlight! link @lsp.type.variable Identifier
    if &background is# 'light'
        " Default colors only used with a light background.
        "highlight ColorColumn  cterm=NONE ctermbg=LightRed ctermfg=NONE gui=NONE guibg=#ffd7d7 guifg=NONE guisp=NONE
        "highlight CursorColumn  cterm=NONE ctermbg=LightGrey ctermfg=NONE gui=NONE guibg=#aaaaaa guifg=NONE guisp=NONE
        "highlight CursorLine  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
        "highlight CursorLineNr  cterm=underline,nocombine ctermbg=NONE ctermfg=Brown gui=underline,nocombine guibg=NONE guifg=#aa5500 guisp=NONE
        "highlight DiffAdd  cterm=NONE ctermbg=LightBlue ctermfg=NONE gui=NONE guibg=#5fd7ff guifg=NONE guisp=NONE
        "highlight DiffChange  cterm=NONE ctermbg=LightMagenta ctermfg=NONE gui=NONE guibg=#ffd7ff guifg=NONE guisp=NONE
        "highlight DiffDelete  cterm=NONE ctermbg=LightCyan ctermfg=Blue gui=NONE guibg=#afffff guifg=#5555ff guisp=NONE
        "highlight Directory  cterm=NONE ctermbg=NONE ctermfg=DarkBlue gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
        "highlight FoldColumn  cterm=NONE ctermbg=Grey ctermfg=DarkBlue gui=NONE guibg=#a8a8a8 guifg=#0000aa guisp=NONE
        "highlight Folded  cterm=NONE ctermbg=Grey ctermfg=DarkBlue gui=NONE guibg=#a8a8a8 guifg=#0000aa guisp=NONE
        "highlight LineNr  cterm=NONE ctermbg=NONE ctermfg=Brown gui=NONE guibg=NONE guifg=#aa5500 guisp=NONE
        "highlight MatchParen  cterm=NONE ctermbg=Cyan ctermfg=NONE gui=NONE guibg=#55ffff guifg=NONE guisp=NONE
        "highlight MoreMsg  cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
        "highlight Pmenu  cterm=NONE ctermbg=LightMagenta ctermfg=Black gui=NONE guibg=#ffd7ff guifg=#000000 guisp=NONE
        "highlight PmenuSel  cterm=NONE ctermbg=LightGrey ctermfg=Black gui=NONE guibg=#aaaaaa guifg=#000000 guisp=NONE
        "highlight PmenuThumb  cterm=NONE ctermbg=Black ctermfg=NONE gui=NONE guibg=#000000 guifg=NONE guisp=NONE
        "highlight Question  cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
        "highlight Search  cterm=NONE ctermbg=Yellow ctermfg=NONE gui=NONE guibg=#ffff55 guifg=NONE guisp=NONE
        "highlight SignColumn  cterm=NONE ctermbg=Grey ctermfg=DarkBlue gui=NONE guibg=#a8a8a8 guifg=#0000aa guisp=NONE
        "highlight SpecialKey  cterm=NONE ctermbg=NONE ctermfg=DarkBlue gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
        "highlight SpellBad  cterm=NONE ctermbg=LightRed ctermfg=NONE gui=NONE guibg=#ffd7d7 guifg=NONE guisp=NONE
        "highlight SpellCap  cterm=NONE ctermbg=LightBlue ctermfg=NONE gui=NONE guibg=#5fd7ff guifg=NONE guisp=NONE
        "highlight SpellLocal  cterm=NONE ctermbg=Cyan ctermfg=NONE gui=NONE guibg=#55ffff guifg=NONE guisp=NONE
        "highlight SpellRare  cterm=NONE ctermbg=LightMagenta ctermfg=NONE gui=NONE guibg=#ffd7ff guifg=NONE guisp=NONE
        "highlight StatusLineTerm  cterm=bold,nocombine ctermbg=DarkGreen ctermfg=White gui=bold,nocombine guibg=#00aa00 guifg=#ffffff guisp=NONE
        "highlight StatusLineTermNC  cterm=NONE ctermbg=DarkGreen ctermfg=White gui=NONE guibg=#00aa00 guifg=#ffffff guisp=NONE
        "highlight TabLine  cterm=underline,nocombine ctermbg=LightGrey ctermfg=Black gui=underline,nocombine guibg=#aaaaaa guifg=#000000 guisp=NONE
        "highlight Title  cterm=NONE ctermbg=NONE ctermfg=DarkMagenta gui=NONE guibg=NONE guifg=#aa00aa guisp=NONE
        "highlight Visual  cterm=NONE ctermbg=Grey ctermfg=Black gui=NONE guibg=#a8a8a8 guifg=#000000 guisp=NONE
        "highlight WarningMsg  cterm=NONE ctermbg=NONE ctermfg=DarkRed gui=NONE guibg=NONE guifg=#aa0000 guisp=NONE
        "highlight Comment  cterm=NONE ctermbg=NONE ctermfg=DarkBlue gui=NONE guibg=NONE guifg=#0000aa guisp=NONE
        "highlight Constant  cterm=NONE ctermbg=NONE ctermfg=DarkRed gui=NONE guibg=NONE guifg=#aa0000 guisp=NONE
        "highlight Special  cterm=NONE ctermbg=NONE ctermfg=DarkMagenta gui=NONE guibg=NONE guifg=#aa00aa guisp=NONE
        "highlight Identifier  cterm=NONE ctermbg=NONE ctermfg=DarkCyan gui=NONE guibg=NONE guifg=#00aaaa guisp=NONE
        "highlight Statement  cterm=NONE ctermbg=NONE ctermfg=Brown gui=NONE guibg=NONE guifg=#aa5500 guisp=NONE
        "highlight PreProc  cterm=NONE ctermbg=NONE ctermfg=DarkMagenta gui=NONE guibg=NONE guifg=#aa00aa guisp=NONE
        "highlight Type  cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
        "highlight Underlined  cterm=underline,nocombine ctermbg=NONE ctermfg=DarkMagenta gui=underline,nocombine guibg=NONE guifg=#aa00aa guisp=NONE
        "highlight Ignore  cterm=NONE ctermbg=NONE ctermfg=White gui=NONE guibg=NONE guifg=#ffffff guisp=NONE
        "highlight Added  cterm=NONE ctermbg=NONE ctermfg=DarkGreen gui=NONE guibg=NONE guifg=#00aa00 guisp=NONE
        "highlight Changed  cterm=NONE ctermbg=NONE ctermfg=Blue gui=NONE guibg=NONE guifg=#5555ff guisp=NONE
        "highlight Removed  cterm=NONE ctermbg=NONE ctermfg=Red gui=NONE guibg=NONE guifg=#ff5555 guisp=NONE
    else
        " Default colors only used with a dark background.
        "highlight ColorColumn  cterm=NONE ctermbg=DarkRed ctermfg=NONE gui=NONE guibg=#aa0000 guifg=NONE guisp=NONE
        "highlight CursorColumn  cterm=NONE ctermbg=DarkGrey ctermfg=NONE gui=NONE guibg=#6c6c6c guifg=NONE guisp=NONE
        "highlight CursorLine  cterm=underline,nocombine ctermbg=NONE ctermfg=NONE gui=underline,nocombine guibg=NONE guifg=NONE guisp=NONE
        "highlight CursorLineNr  cterm=underline,nocombine ctermbg=NONE ctermfg=Yellow gui=underline,nocombine guibg=NONE guifg=#ffff55 guisp=NONE
        "highlight DiffAdd  cterm=NONE ctermbg=DarkBlue ctermfg=NONE gui=NONE guibg=#0000aa guifg=NONE guisp=NONE
        "highlight DiffChange  cterm=NONE ctermbg=DarkMagenta ctermfg=NONE gui=NONE guibg=#aa00aa guifg=NONE guisp=NONE
        "highlight DiffDelete  cterm=NONE ctermbg=DarkCyan ctermfg=Blue gui=NONE guibg=#00aaaa guifg=#5555ff guisp=NONE
        "highlight Directory  cterm=NONE ctermbg=NONE ctermfg=LightCyan gui=NONE guibg=NONE guifg=#afffff guisp=NONE
        "highlight FoldColumn  cterm=NONE ctermbg=DarkGrey ctermfg=Cyan gui=NONE guibg=#6c6c6c guifg=#55ffff guisp=NONE
        "highlight Folded  cterm=NONE ctermbg=DarkGrey ctermfg=Cyan gui=NONE guibg=#6c6c6c guifg=#55ffff guisp=NONE
        "highlight LineNr  cterm=NONE ctermbg=NONE ctermfg=Yellow gui=NONE guibg=NONE guifg=#ffff55 guisp=NONE
        "highlight MatchParen  cterm=NONE ctermbg=DarkCyan ctermfg=NONE gui=NONE guibg=#00aaaa guifg=NONE guisp=NONE
        "highlight MoreMsg  cterm=NONE ctermbg=NONE ctermfg=LightGreen gui=NONE guibg=NONE guifg=#87ffaf guisp=NONE
        "highlight Pmenu  cterm=NONE ctermbg=Magenta ctermfg=Black gui=NONE guibg=#ff55ff guifg=#000000 guisp=NONE
        "highlight PmenuSel  cterm=NONE ctermbg=Black ctermfg=DarkGrey gui=NONE guibg=#000000 guifg=#6c6c6c guisp=NONE
        "highlight PmenuThumb  cterm=NONE ctermbg=White ctermfg=NONE gui=NONE guibg=#ffffff guifg=NONE guisp=NONE
        "highlight Question  cterm=NONE ctermbg=NONE ctermfg=LightGreen gui=NONE guibg=NONE guifg=#87ffaf guisp=NONE
        "highlight Search  cterm=NONE ctermbg=Yellow ctermfg=Black gui=NONE guibg=#ffff55 guifg=#000000 guisp=NONE
        "highlight SignColumn  cterm=NONE ctermbg=DarkGrey ctermfg=Cyan gui=NONE guibg=#6c6c6c guifg=#55ffff guisp=NONE
        "highlight SpecialKey  cterm=NONE ctermbg=NONE ctermfg=LightBlue gui=NONE guibg=NONE guifg=#5fd7ff guisp=NONE
        "highlight SpellBad  cterm=NONE ctermbg=Red ctermfg=NONE gui=NONE guibg=#ff5555 guifg=NONE guisp=NONE
        "highlight SpellCap  cterm=NONE ctermbg=Blue ctermfg=NONE gui=NONE guibg=#5555ff guifg=NONE guisp=NONE
        "highlight SpellLocal  cterm=NONE ctermbg=Cyan ctermfg=NONE gui=NONE guibg=#55ffff guifg=NONE guisp=NONE
        "highlight SpellRare  cterm=NONE ctermbg=Magenta ctermfg=NONE gui=NONE guibg=#ff55ff guifg=NONE guisp=NONE
        "highlight StatusLineTerm  cterm=bold,nocombine ctermbg=LightGreen ctermfg=Black gui=bold,nocombine guibg=#87ffaf guifg=#000000 guisp=NONE
        "highlight StatusLineTermNC  cterm=NONE ctermbg=LightGreen ctermfg=Black gui=NONE guibg=#87ffaf guifg=#000000 guisp=NONE
        "highlight TabLine  cterm=underline,nocombine ctermbg=DarkGrey ctermfg=White gui=underline,nocombine guibg=#6c6c6c guifg=#ffffff guisp=NONE
        "highlight Title  cterm=NONE ctermbg=NONE ctermfg=LightMagenta gui=NONE guibg=NONE guifg=#ffd7ff guisp=NONE
        "highlight Visual  cterm=NONE ctermbg=Grey ctermfg=Black gui=NONE guibg=#a8a8a8 guifg=#000000 guisp=NONE
        "highlight WarningMsg  cterm=NONE ctermbg=NONE ctermfg=LightRed gui=NONE guibg=NONE guifg=#ffd7d7 guisp=NONE
        "highlight Comment  cterm=NONE ctermbg=NONE ctermfg=Cyan gui=NONE guibg=NONE guifg=#55ffff guisp=NONE
        "highlight Constant  cterm=NONE ctermbg=NONE ctermfg=Magenta gui=NONE guibg=NONE guifg=#ff55ff guisp=NONE
        "highlight Special  cterm=NONE ctermbg=NONE ctermfg=LightRed gui=NONE guibg=NONE guifg=#ffd7d7 guisp=NONE
        "highlight Identifier  cterm=bold,nocombine ctermbg=NONE ctermfg=Cyan gui=bold,nocombine guibg=NONE guifg=#55ffff guisp=NONE
        "highlight Statement  cterm=NONE ctermbg=NONE ctermfg=Yellow gui=NONE guibg=NONE guifg=#ffff55 guisp=NONE
        "highlight PreProc  cterm=NONE ctermbg=NONE ctermfg=LightBlue gui=NONE guibg=NONE guifg=#5fd7ff guisp=NONE
        "highlight Type  cterm=NONE ctermbg=NONE ctermfg=LightGreen gui=NONE guibg=NONE guifg=#87ffaf guisp=NONE
        "highlight Underlined  cterm=underline,nocombine ctermbg=NONE ctermfg=LightBlue gui=underline,nocombine guibg=NONE guifg=#5fd7ff guisp=NONE
        "highlight Ignore  cterm=NONE ctermbg=NONE ctermfg=Black gui=NONE guibg=NONE guifg=#000000 guisp=NONE
        "highlight Added  cterm=NONE ctermbg=NONE ctermfg=Green gui=NONE guibg=NONE guifg=#55ff55 guisp=NONE
        "highlight Changed  cterm=NONE ctermbg=NONE ctermfg=Blue gui=NONE guibg=NONE guifg=#5555ff guisp=NONE
        "highlight Removed  cterm=NONE ctermbg=NONE ctermfg=Red gui=NONE guibg=NONE guifg=#ff5555 guisp=NONE
    endif
    " === END code from Neovim runtime/colors/vim.lua ===
endif
