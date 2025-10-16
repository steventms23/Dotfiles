" ==================================================================
"  Plugin Manager: vim-plug
" ==================================================================
call plug#begin('~/.vim/plugged')

" --- UI & Appearance ---
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'yggdroot/indentline'
Plug 'itchyny/vim-cursorword'
Plug 'edkolev/tmuxline.vim'

" --- Themes ---
Plug 'morhetz/gruvbox'         " warm, earthy theme
Plug 'dracula/vim'             " dark purple aesthetic
Plug 'tomasr/molokai'          " classic molokai scheme
Plug 'rakr/vim-one'            " VSCode/Atom look

" --- File Navigation ---
Plug 'preservim/nerdtree'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" --- Git Integration ---
Plug 'tpope/vim-fugitive'
Plug 'rbong/vim-flog'
Plug 'airblade/vim-gitgutter'

" --- Editing Productivity ---
Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'jiangmiao/auto-pairs'
Plug 'junegunn/vim-easy-align'
Plug 'easymotion/vim-easymotion'
Plug 'machakann/vim-highlightedyank'

" --- Syntax & Language Support ---
Plug 'sheerun/vim-polyglot'
Plug 'hashivim/vim-terraform'
Plug 'pearofducks/ansible-vim'
Plug 'dense-analysis/ale'
Plug 'psf/black'

call plug#end()

" ==================================================================
"  UI & Display
" ==================================================================
syntax on
set number
set relativenumber
set showmatch
set cursorline
set colorcolumn=100
set background=dark
set encoding=utf-8
set termencoding=utf-8
set laststatus=2
set noshowmode
set ruler
set scrolloff=4
set signcolumn=yes
colorscheme gruvbox

" ==================================================================
"  Airline Configuration
" ==================================================================
let g:airline_powerline_fonts = 1
let g:airline_theme = 'molokai'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'default'

let g:tmuxline_powerline_separators = 1
let g:tmuxline_separators = {'left':'','left_alt':'','right':'','right_alt':'','space':' '}
let g:tmuxline_preset = 'full'      " classic powerline layout

" ==================================================================
"  NERDTree
" ==================================================================
map <C-n> :NERDTreeToggle<CR>
let NERDTreeShowHidden=1

" ==================================================================
"  FZF - File Fuzzy Finder
" ==================================================================
nnoremap <C-p> :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>l :Lines<CR>

" ==================================================================
"  Git Integration
" ==================================================================
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gl :Flog<CR>
nnoremap <leader>gb :Git blame<CR>

" ==================================================================
"  ALE (Linting / Fixing)
" ==================================================================
let g:ale_fix_on_save = 1
let g:ale_linters_explicit = 1
let g:ale_fixers = {
\   'python': ['black'],
\   'terraform': ['terraform_fmt'],
\   'yaml': ['prettier'],
\   'bash': ['shfmt'],
\}

" ==================================================================
"  Highlight Trailing Whitespace (fixed)
" ==================================================================
" --- Trailing whitespace highlighting (safe) ---
" Define highlight group early so it exists before autocommands
highlight default ExtraWhitespace ctermbg=red guibg=red

augroup HighlightWhitespace
  autocmd!
  autocmd ColorScheme * highlight default ExtraWhitespace ctermbg=red guibg=red
  autocmd BufWinEnter,VimEnter,WinEnter * silent! match ExtraWhitespace /\s\+$/
  autocmd InsertEnter * silent! match ExtraWhitespace /\s\+\%#\@<!$/
  autocmd InsertLeave * silent! match ExtraWhitespace /\s\+$/
augroup END

" ==================================================================
"  Miscellaneous Usability
" ==================================================================
set clipboard=unnamedplus
set hidden
set expandtab
set tabstop=2
set shiftwidth=2
set smartindent
set wildmenu
set wildmode=longest:list,full
set backspace=indent,eol,start
set incsearch
set ignorecase
set smartcase
set splitbelow
set splitright

" ==================================================================
"  Keybindings Summary
" ==================================================================
"  Ctrl+N → Toggle file explorer
"  Ctrl+P → Fuzzy file search
"  <Leader>gs → Git status (fugitive)
"  <Leader>gl → Git log (flog)
"  <Leader>b  → Switch buffer
"  <Leader>l  → Search lines in file
" ==================================================================

