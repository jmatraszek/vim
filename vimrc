" vim:fdm=marker:foldenable

" PLUGINS {{{
" Plugins live in ~/.vim/plugged (gitignored). Versions are pinned in
" plug.lock.vim: restore with `vim -S ~/.vim/plug.lock.vim`, refresh after
" :PlugUpdate with `:PlugSnapshot! ~/.vim/plug.lock.vim`.
call plug#begin('~/.vim/plugged')

" defaults
Plug 'tpope/vim-sensible'

" UI
Plug 'romainl/Apprentice'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'TaDaa/vimade', { 'on': ['VimadeEnable', 'VimadeToggle'] }

" navigation
Plug 'Yggdroot/LeaderF', { 'do': ':LeaderfInstallCExtension' }
Plug 'lambdalisue/fern.vim'
Plug 'lambdalisue/fern-git-status.vim'
Plug 'lambdalisue/fern-renderer-nerdfont.vim'
Plug 'lambdalisue/glyph-palette.vim'
Plug 'lambdalisue/nerdfont.vim'
Plug 'mcchrish/nnn.vim'
Plug 'preservim/tagbar'
Plug 'ludovicchabant/vim-gutentags'
Plug 'mbbill/undotree'

" git
Plug 'tpope/vim-fugitive'
Plug 'mhinz/vim-signify'

" editing
Plug 'tpope/vim-abolish'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-surround'
Plug 'cohama/lexima.vim'
Plug 'junegunn/vim-easy-align'
Plug 'AndrewRadev/splitjoin.vim'
Plug 'maxbrunsfeld/vim-yankstack'
Plug 'moll/vim-bbye'
Plug 'AaronLasseigne/yank-code'

" completion, LSP, snippets
Plug 'yegappan/lsp'
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'github/copilot.vim', { 'on': 'Copilot' }

" languages
Plug 'sheerun/vim-polyglot'
Plug 'vim-ruby/vim-ruby'
Plug 'tpope/vim-rails'
Plug 'chrisbra/csv.vim'
Plug 'jamessan/vim-gnupg'
" not loaded, use :call plug#load('vim-yaml-helper')
Plug 'lmeijvogel/vim-yaml-helper', { 'on': [] }

" tools
Plug 'preservim/vimux'

call plug#end()

" install missing plugins on first start
if !empty(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" source sensible now, not after vimrc, so settings below can override it
" (e.g. the tags it would prepend)
runtime! plugin/sensible.vim
" PLUGINS }}}

" BASIC SETTINGS {{{
set hidden
set showmode
set backup " keep a backup file
" trailing // names files after their full path, so same-named files from
" different projects do not overwrite each other
set backupdir=~/.tmp-vim//
set directory=~/.tmp-vim/swap//
for s:dir in [&backupdir, &directory]
    let s:dir = expand(substitute(s:dir, '/\+$', '', ''))
    if !isdirectory(s:dir)
        call mkdir(s:dir, 'p', 0700)
    endif
endfor
set history=500 " keep 50 lines of command line history
set showmatch "show matching brackets/parenthesis
set incsearch " do incremental searching
set wildignore+=*.o,*.obj,.git,public/system,build/**
set number
set fencs=utf8
set enc=utf8
set mouse=a " select using mouse with shift pressed on
set formatoptions=tcqomM
set autoindent
set ignorecase
set smartcase
set smarttab
set nolist
set listchars=tab:▸\ ,eol:¬
set foldmethod=indent
set nofoldenable
set updatetime=100
set lazyredraw
set tags=.vimtags;/
set shiftround " https://vimtricks.com/p/ensuring-aligned-indentation/

let mapleader=","

" CHANGE CURSOR SHAPE IN DIFFERENT MODES (DECSCUSR: bar in insert,
" underline in replace, block otherwise)
let &t_SI = "\<Esc>[6 q"
let &t_SR = "\<Esc>[4 q"
let &t_EI = "\<Esc>[2 q"

" Alacritty sends Ctrl+Tab / Ctrl+Shift+Tab as CSI-u (\e[9;5u, \e[9;6u), which
" both herdr and tmux parse. tmux only forwards them to apps that ask for
" modifyOtherKeys, and vim does not ask for it under TERM=tmux-256color.
if exists('$TMUX')
  let &t_TI = "\<Esc>[>4;2m"
  let &t_TE = "\<Esc>[>4;m"
endif
set <F18>=
cnoremap <M-BS> 
cnoremap <F18> 
inoremap <M-BS> 
inoremap <F18> 

" CustomFoldText {{{
" http://www.gregsexton.org/2011/03/improving-the-text-displayed-in-a-fold/
function! CustomFoldText() abort
    "get first non-blank line
    let fs = v:foldstart
    while getline(fs) =~ '^\s*$' | let fs = nextnonblank(fs + 1)
    endwhile
    if fs > v:foldend
        let line = getline(v:foldstart)
    else
        let line = substitute(getline(fs), '\t', repeat(' ', &tabstop), 'g')
    endif

    let w = winwidth(0) - &foldcolumn - (&number ? 8 : 0)
    let foldSize = 1 + v:foldend - v:foldstart
    let foldSizeStr = " " . foldSize . " lines "
    let foldLevelStr = repeat("+--", v:foldlevel)
    let lineCount = line("$")
    let foldPercentage = printf("[%.1f", (foldSize*1.0)/lineCount*100) . "%] "
    let expansionString = " " . repeat(".", w - strwidth(foldSizeStr.line.foldLevelStr.foldPercentage))
    return line . expansionString . foldSizeStr . foldPercentage . foldLevelStr
endf
set foldtext=CustomFoldText()
" CustomFoldText }}}

" BASIC SETTINGS }}}

" GUI {{{
if &t_Co > 2 || has("gui_running")
    set t_8f=[38;2;%lu;%lu;%lum
    set t_8b=[48;2;%lu;%lu;%lum
    set termguicolors
    syntax on
    set background=dark
    set hlsearch
    set cursorline
    colorscheme apprentice
endif
if has("gui_running")
    set guifont=Iosevka\ Regular\ 10
    set guioptions=aegit " no toolbar or menu
    set guiheadroom=0
endif
" GUI }}}

" BBYE {{{
command BD Bdelete
command BW Bwipeout
" BBYE }}}

" AIRLINE {{{
let g:airline#extensions#tagbar#enabled = 0
let g:airline_powerline_fonts=1
let g:airline_inactive_collapse=0
let g:airline_highlighting_cache = 1
let g:airline_theme='bubblegum'
let g:airline#extensions#branch#displayed_head_limit = 17
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_idx_mode = 1
nmap <leader>1 <Plug>AirlineSelectTab1
nmap <leader>2 <Plug>AirlineSelectTab2
nmap <leader>3 <Plug>AirlineSelectTab3
nmap <leader>4 <Plug>AirlineSelectTab4
nmap <leader>5 <Plug>AirlineSelectTab5
nmap <leader>6 <Plug>AirlineSelectTab6
nmap <leader>7 <Plug>AirlineSelectTab7
nmap <leader>8 <Plug>AirlineSelectTab8
nmap <leader>9 <Plug>AirlineSelectTab9
nmap <C-Tab> <Plug>AirlineSelectNextTab
nmap <C-S-Tab> <Plug>AirlineSelectPrevTab
let g:airline#extensions#tabline#formatter = 'unique_tail_improved'
" AIRLINE }}}

" LEADERF {{{
" don't show the help in normal mode
let g:Lf_HideHelp = 1
let g:Lf_UseCache = 0
let g:Lf_UseVersionControlTool = 1
let g:Lf_IgnoreCurrentBufferName = 1
let g:Lf_ShowDevIcons = 1
" popup mode
let g:Lf_WindowPosition = 'popup'
let g:Lf_PreviewInPopup = 1
let g:Lf_StlSeparator = { 'left': "\ue0b0", 'right': "\ue0b2", 'font': "Iosevka" }
let g:Lf_PreviewResult = {'Function': 0, 'BufTag': 0 }
let g:Lf_RgConfig = ["--max-columns=150", "--glob=!node_modules/*", "--glob=!dist/*",]

let g:Lf_ShortcutF = "<leader>ff"
noremap <leader>fb :<C-U><C-R>=printf("Leaderf buffer %s", "")<CR><CR>
noremap <leader>fm :<C-U><C-R>=printf("Leaderf mru %s", "")<CR><CR>
noremap <leader>ft :<C-U><C-R>=printf("Leaderf bufTag %s", "")<CR><CR>
noremap <leader>fl :<C-U><C-R>=printf("Leaderf line %s", "")<CR><CR>

" Search current word in current buffer
noremap <leader>fW :<C-U><C-R>=printf("Leaderf! rg --current-buffer -e %s ", expand("<cword>"))<CR><CR>
" Search current word
noremap <leader>fw :<C-U><C-R>=printf("Leaderf! rg -e %s ", expand("<cword>"))<CR><CR>
" Search
noremap <leader>fs :<C-U><C-R>=printf("Leaderf! rg -e ")<CR>
" Search visually selected text literally
xnoremap <leader>fv :<C-U><C-R>=printf("Leaderf! rg -F -e %s ", leaderf#Rg#visual())<CR>
" Recall last search
noremap <leader>fS :<C-U>Leaderf! rg --recall<CR>
" }}}

" NNN {{{
" Disable default mappings
let g:nnn#set_default_mappings = 0
" Set custom mappings
nnoremap <silent> <leader>nn :NnnPicker<CR>
" Start n³ in the current file's directory
nnoremap <silent> <leader>nh :NnnPicker %:p:h<CR>
" }}}

" FERN {{{
nnoremap <silent> <leader>fr :Fern . -drawer<CR>
let g:fern#renderer = "nerdfont"
" }}}

" UNDOTREE {{{
if has("persistent_undo")
    set undodir=~/.undo-vim/
    set undofile
endif
nmap <silent> <Leader>ut :UndotreeToggle<CR>
" UNDOTREE }}}

" YANKSTACK {{{
let g:yankstack_map_keys = 0
nmap <C-p> <Plug>yankstack_substitute_older_paste
nmap <C-n> <Plug>yankstack_substitute_newer_paste
call yankstack#setup() " this should be called before any custom mappings related to yanking
" YANKSTACK }}}

" TAGBAR {{{
nmap <silent> <Leader>tg :TagbarToggle<CR>
" TAGBAR }}}

" FUGITIVE {{{
nmap <leader>gw :Gwrite<cr>
nmap <leader>gc :Git commit<cr>
" FUGITIVE }}}

" LSP {{{
" Servers are registered only when their binary is on $PATH. With several
" servers for one filetype, the first one defined handles navigation and
" completion, later ones fill in what it lacks (formatting); diagnostics from
" all of them are merged.
let s:lsp_servers = [
    \ #{name: 'ruby-lsp', filetype: ['ruby', 'eruby'], path: expand('~/.vim/bin/ruby-lsp'), args: [],
    \   initializationOptions: #{formatter: 'rubocop', linters: ['rubocop']}},
    \ #{name: 'terraformls', filetype: ['terraform', 'terraform-vars', 'hcl'], path: 'terraform-ls', args: ['serve']},
    \ #{name: 'tflint', filetype: ['terraform'], path: 'tflint', args: ['--langserver']},
    \ #{name: 'ansiblels', filetype: ['yaml.ansible'], path: 'ansible-language-server', args: ['--stdio'],
    \   workspaceConfig: #{ansible: #{
    \     ansible: #{path: 'ansible'},
    \     python: #{interpreterPath: 'python3'},
    \     validation: #{enabled: v:true, lint: #{enabled: v:true, path: 'ansible-lint'}}}}},
    \ #{name: 'yamlls', filetype: ['yaml'], path: 'yaml-language-server', args: ['--stdio'],
    \   workspaceConfig: #{yaml: #{schemaStore: #{enable: v:true, url: 'https://www.schemastore.org/api/json/catalog.json'}}}},
    \ #{name: 'marksman', filetype: ['markdown'], path: 'marksman', args: ['server']},
    \ #{name: 'rumdl', filetype: ['markdown'], path: 'rumdl', args: ['server']},
    \ #{name: 'rust-analyzer', filetype: ['rust'], path: 'rust-analyzer', args: [], syncInit: v:true,
    \   initializationOptions: #{check: #{command: 'clippy'}}},
    \ #{name: 'pyright', filetype: ['python'], path: 'pyright-langserver', args: ['--stdio']},
    \ #{name: 'ruff', filetype: ['python'], path: 'ruff', args: ['server']},
    \ #{name: 'bashls', filetype: ['sh', 'bash'], path: 'bash-language-server', args: ['start']},
    \ #{name: 'dockerls', filetype: ['dockerfile'], path: 'docker-langserver', args: ['--stdio']},
    \ #{name: 'clangd', filetype: ['c', 'cpp'], path: 'clangd', args: ['--background-index']},
    \ #{name: 'gopls', filetype: ['go', 'gomod'], path: 'gopls', args: ['serve']},
    \ #{name: 'tsserver', filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'], path: 'typescript-language-server', args: ['--stdio']},
    \ #{name: 'vimls', filetype: ['vim'], path: 'vim-language-server', args: ['--stdio']},
    \ ]

function! s:LspSetup() abort
    call LspOptionsSet(#{
        \ completionMatcher: 'fuzzy',
        \ ignoreMissingServer: v:true,
        \ showDiagOnStatusLine: v:true,
        \ ultisnipsSupport: v:true,
        \ useBufferCompletion: v:true,
        \ })
    call LspAddServer(filter(copy(s:lsp_servers), 'executable(v:val.path)'))
endfunction

function! s:LspMappings() abort
    nnoremap <buffer> <silent> gd <Cmd>LspGotoDefinition<CR>
    nnoremap <buffer> <silent> gr <Cmd>LspShowReferences<CR>
    nnoremap <buffer> <silent> K <Cmd>LspHover<CR>
    nnoremap <buffer> <silent> [d <Cmd>LspDiag prev<CR>
    nnoremap <buffer> <silent> ]d <Cmd>LspDiag next<CR>
    nnoremap <buffer> <silent> <leader>dl <Cmd>LspDiag show<CR>
    nnoremap <buffer> <silent> <leader>rn <Cmd>LspRename<CR>
    nnoremap <buffer> <silent> <leader>ca <Cmd>LspCodeAction<CR>
    nnoremap <buffer> <silent> <leader>lf <Cmd>LspFormat<CR>
endfunction

augroup lspConfig
    autocmd!
    autocmd User LspSetup call s:LspSetup()
    autocmd User LspAttached call s:LspMappings()
augroup END

set completeopt-=preview
set completeopt+=popup

" cycle completion candidates like YCM did: each one is inserted as you
" move, keep typing to accept
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
" LSP }}}

" ULTISNIPS {{{
let g:UltiSnipsExpandTrigger="<c-tab>"
let g:UltiSnipsListSnippets="<c-l>"
" ULTISNIPS }}}

" GUTENTAGS {{{
let g:gutentags_ctags_tagfile = '.vimtags'
" index only files rg would search: respects .gitignore, so node_modules,
" build output and installed plugins stay out of the tags file
let g:gutentags_file_list_command = 'rg --files'
" GUTENTAGS }}}
"
" SQLFMT {{{
vnoremap <leader>sf ! sqlformat -r -k upper -<cr>
" SQLFMT }}}

" VIMADE {{{
let g:vimade = {}
let g:vimade.recipe = ['default', {'animate': v:false}]
let g:vimade.fadelevel = 0.7
" VIMADE }}}

" VIMUX {{{
 map <Leader>rf :call VimuxRunCommand("clear; dcr rspec " . bufname("%"))<CR>
 map <Leader>rs :call VimuxRunCommand("clear; dcr rspec " . bufname("%") . ":" . line('.'))<CR>
 map <Leader>rw :call VimuxRunCommand("clear; dcr rspec spec")<CR>
 map <Leader>vp :VimuxPromptCommand<CR>
 map <Leader>vl :VimuxRunLastCommand<CR>
 map <Leader>vi :VimuxInspectRunner<CR>
 map <Leader>vq :VimuxCloseRunner<CR>
 map <Leader>vx :VimuxInterruptRunner<CR>
 map <Leader>vz :call VimuxZoomRunner()<CR>
" VIMUX }}}

" YANKCODE {{{
map <leader>y <plug>YankCode
" YANKCODE }}}

" COMMENT {{{
" built-in replacement for vim-commentary (gc, gcc), Vim 9.1+
packadd! comment
" COMMENT }}}

" EASY ALIGN {{{
xmap ga <Plug>(EasyAlign)
nmap ga <Plug>(EasyAlign)
" EASY ALIGN }}}

" COPILOT {{{
imap <silent><script><expr> <C-J> copilot#Accept("\<CR>")
let g:copilot_no_tab_map = v:true
" }}}

" KEY MAPPING {{{
" moving in a right way :)
nnoremap <up> <nop>
nnoremap <down> <nop>
nnoremap <left> <nop>
nnoremap <right> <nop>
nnoremap j gj
nnoremap k gk
" enter command mode quickly
nnoremap ; :

nmap Y y$
nmap S hs

" windows movement
map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

map Q gqap
" gn is the built-in "operate on next match" motion, do not shadow it
nnoremap <silent> <leader><space> :nohlsearch<CR>
map <silent> <A-]> :pop<CR>
cmap w!! w !sudo tee % >/dev/null

nnoremap + O<esc>
nnoremap _ o<esc>
" Remove the Windows ^M - when the encodings gets messed up
noremap <Leader>m mmHmt:%s/<C-V><cr>//ge<cr>'tzt'm

" KEY MAPPINGS }}}

" PROSE {{{
command! Prose setlocal spell spelllang=pl,en
command! Code setlocal nospell
if !has('gui_running')
  highlight clear SpellBad
  highlight SpellBad term=standout ctermfg=1 term=underline cterm=underline
  highlight clear SpellCap
  highlight SpellCap term=underline cterm=underline
  highlight clear SpellRare
  highlight SpellRare term=underline cterm=underline
  highlight clear SpellLocal
  highlight SpellLocal term=underline cterm=underline
end
" PROSE }}}

" AUTOCMD {{{
" Keep cursor, view and search history intact. Skip filetypes where
" trailing spaces mean something: markdown hard breaks, the mail "-- "
" signature separator, diff context lines.
function! s:StripTrailingSpaces() abort
    if &binary || index(['markdown', 'mail', 'diff', 'gitsendemail'], &filetype) >= 0
        return
    endif
    let l:view = winsaveview()
    keeppatterns %s/\s\+$//e
    call winrestview(l:view)
endfunction

augroup removeTrailingSpaces
  autocmd!
  autocmd BufWritePre * call s:StripTrailingSpaces()
augroup END

augroup vimInMutt
    autocmd!
    autocmd BufRead /tmp/neomutt* :source ~/.vim/mail.vim
augroup END
" AUTOCMD }}}
