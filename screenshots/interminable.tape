# Script to create screenshots with https://github.com/charmbracelet/vhs

# Settings
Set Width 800
Set Height 600
Set Padding 0
Set Margin 0
Set FontSize 16
Set TypingSpeed 0

# Run Vim with interminable colorscheme
Type "vim -u NONE -i NONE --cmd 'set rtp^=. | set bg=dark | set spell | syntax enable | colorscheme interminable' colors/interminable.vim"
Enter

# Wait for load, then screenshot
Sleep 0.1s
Screenshot screenshots/interminable.png

# Switch to interminable-undercurl colorscheme
Type ":colorscheme interminable-undercurl | edit colors/interminable-undercurl.vim"
Enter

# Clear cmdline <https://vi.stackexchange.com/a/17366>
Ctrl+L

# Wait for load, then screenshot
Sleep 0.1s
Screenshot screenshots/interminable-undercurl.png

# Exit Vim
Type "ZZ"
