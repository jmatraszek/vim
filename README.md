## Prerequisites
*   Vim 9.1 or newer, built with `+python3` (UltiSnips, LeaderF) and
    `+vim9script` (lsp, the built-in comment package)
*   `rg` (LeaderF search, gutentags file list) and Universal Ctags (gutentags)
*   sqlfmt depends on sqlparse: `pacman -S python-sqlparse`
*   LeaderF and fern depend on the `nerd-fonts` Arch package group.
*   Language servers on `$PATH`; see the LSP section in `vimrc` for the list.
    Servers that are not installed are skipped.
*   Some other plugins depend on other external programs/libraries. Please
    refer to plugins' documentation for more information.


## Installation
Clone the repository and link the vimrc:

    git clone https://github.com/jmatraszek/vim.git ~/.vim
    ln -s .vim/vimrc ~/.vimrc

Start vim. Missing plugins are installed into `~/.vim/plugged` on the first
start. To install exactly the pinned versions instead:

    vim -S ~/.vim/plug.lock.vim

Backup, swap and undo directories are created on start.


## Plugins
Plugins are managed with [vim-plug](https://github.com/junegunn/vim-plug)
and listed in the PLUGINS section of `vimrc`, grouped by function.

*   Add: add a `Plug` line, then run `:PlugInstall`.
*   Remove: delete the `Plug` line and its configuration, then run
    `:PlugClean`.
*   Plugins declared with `'on'` are loaded on demand, e.g.
    vim-yaml-helper with `:call plug#load('vim-yaml-helper')`.


## Update

    :PlugUpdate
    :PlugSnapshot! ~/.vim/plug.lock.vim

Then commit `plug.lock.vim`. To upgrade vim-plug itself, run `:PlugUpgrade`
and commit `autoload/plug.vim`.
