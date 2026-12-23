vim-interminable
================

[![Build Status](https://img.shields.io/github/actions/workflow/status/kevinoid/vim-interminable/ci-vim.yml?branch=main&style=flat&label=build)](https://github.com/kevinoid/vim-interminable/actions/workflows/ci-vim.yml?query=branch%3Amain)

A color scheme for [Vim](https://www.vim.org/) and
[Neovim](https://neovim.io/) which attempts to faithfully reproduce the
default Vim terminal color scheme in
[GUI](https://vimhelp.org/gui.txt.html#gui) mode (for both
[GVim](https://vimhelp.org/starting.txt.html#gvim) and
['termguicolors'](https://vimhelp.org/options.txt.html#%27termguicolors%27)),
with optional support for spelling undercurl.

Screenshot of `interminable`:

![Screenshot of colors/interminable.vim in Vim with the appearance of the
default terminal color scheme](screenshots/interminable.png "Screenshot of
interminable color scheme")

Screenshot of `interminable-undercurl`:

![Screenshot of colors/interminable-undercurl.vim in Vim with the appearance
of the default terminal color scheme with red undercurl below misspelled
words](screenshots/interminable-undercurl.png "Screenshot of
interminable-undercurl color scheme")


## Features

- Compatible with Vim 8.0+ and Neovim 0.5+.
- Optional undercurl for `Spell*` groups.


## Installation

This color scheme can be installed using a plugin manager:

| Plugin Manager                                       | Command                                 |
| ---------------------------------------------------- | --------------------------------------- |
| [NeoBundle](https://github.com/Shougo/neobundle.vim) | `NeoBundle 'kevinoid/vim-interminable'` |
| [Vim-plug](https://github.com/junegunn/vim-plug)     | `Plug 'kevinoid/vim-interminable'`      |
| [Vundle](https://github.com/VundleVim/Vundle.vim)    | `Plugin 'kevinoid/vim-interminable'`    |

Or git:

| ['runtimepath'](https://vimhelp.org/options.txt.html#%27runtimepath%27) Manager | Command                                                                                                 |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| [Vim packages](https://vimhelp.org/repeat.txt.html#packages)                    | `git clone https://github.com/kevinoid/vim-interminable.git ~/.vim/pack/plugins/start/vim-interminable` |
| [pathogen.vim](https://github.com/tpope/vim-pathogen)                           | `git clone https://github.com/kevinoid/vim-interminable.git ~/.vim/bundle/vim-interminable`             |

Or by saving <colors/interminable.vim> into
['runtimepath'](https://vimhelp.org/options.txt.html#%27runtimepath%27) (e.g.
`~/.vim/colors/`).

Once installed, it can be loaded by running [`:colorscheme
interminable`](https://vimhelp.org/syntax.txt.html#%3Acolorscheme).  It can be
loaded by default by adding the command to
[vimrc](https://vimhelp.org/starting.txt.html#vimrc).


## Undercurl

Using a background color for spelling issues is visually noisy and lacks
sufficient contrast with many foreground colors.  To avoid these problems and
use the conventional colored undercurl (or colored underline on terminals
which don't support undercurl), a `interminable-undercurl` color scheme is
also provided by this package.

To use it, install this package as described above (additionally saving
<colors/interminable-undercurl.vim> into
['runtimepath'](https://vimhelp.org/options.txt.html#%27runtimepath%27)
alongside <colors/interminable.vim>, if downloaded individually), then
run [`:colorscheme
interminable-undercurl`](https://vimhelp.org/syntax.txt.html#%3Acolorscheme).


## Divergences

There are a few divergences between the default terminal color scheme in Vim
and Neovim:

- `DiffText` has `ctermfg=Black` when `&bg == 'dark'`, and
  `DiffAdd` and `DiffChange` have `ctermfg=Black` when `&bg == 'light'` in Vim
  since [patch
  9.2.0831](https://github.com/vim/vim/commit/e10bba88c22c6734c4a3a085ecc9e09d3062a217)),
  which has not (as of v0.13.0) been ported to Neovim. This change is kept in
  vim-interminable to improve readability.
- `TabLine` and `TabLineSel` have `nocombine` in `cterm` in Neovim since
  [3f25e81c5b](https://github.com/neovim/neovim/commit/3f25e81c5bc82fe5eaed3b597a1bc647e50ea5a4).
  This change is kept in vim-interminable to avoid unintended attribute
  inheritance in Neovim due to
  [#29976](https://github.com/neovim/neovim/pull/29976).


## Contributing

Contributions are welcome.  See the [Contributing Guidelines](CONTRIBUTING.md)
and [Code of Conduct](CODE_OF_CONDUCT.md).


## License

This project is available under the terms of the [Apache License
2.0](LICENSE.txt). See the [summary at
TLDRLegal](https://www.tldrlegal.com/license/apache-license-2-0-apache-2-0).
