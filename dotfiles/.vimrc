" Basic settings
set nocompatible

let mapleader=" "
nnoremap <Space> <Nop>
set timeoutlen=500
set ttimeoutlen=10

" Filetype / syntax
filetype plugin indent on
syntax on

" UI
set number          " show line numbers
set showcmd         " show partial commands
set showmode        " show current mode
set nowrap          " do not wrap long lines
set relativenumber  " show relative line number

" Indentation / tabs
set shiftwidth=4
set tabstop=4
set expandtab       " use spaces instead of tabs

" Files
set nobackup

" Search
set hlsearch        " highlight matches
set ignorecase      " case-insensitive search...
set smartcase       " ...unless pattern has uppercase

" Wildmenu completion
set wildmenu
set wildmode=list:longest
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx

" ------------------------------------------------------------------
" Plugins (vim-plug)
" ------------------------------------------------------------------
call plug#begin('~/.vim/plugged')

" Colorscheme
Plug 'nanotech/jellybeans.vim'

" Terraform basics (syntax, fmt, etc.)
Plug 'hashivim/vim-terraform'

" Linter engine used by terraform-completion (required for full features)
Plug 'vim-syntastic/syntastic'

" Terraform completion + docs
Plug 'juliosueiras/vim-terraform-completion'

" GitHub Copilot (if you’re using it)
Plug 'github/copilot.vim'

" NERDTree (file explorer)
Plug 'preservim/nerdtree'

call plug#end()

" ------------------------------------------------------------------
" Colorscheme
" ------------------------------------------------------------------
colorscheme jellybeans

" ------------------------------------------------------------------
"  GitHub Copilot configuration
" ------------------------------------------------------------------

imap <silent><expr> <C-k> copilot#Dismiss()

" ------------------------------------------------------------------
" Terraform configuration
" ------------------------------------------------------------------
let g:terraform_align = 1
let g:terraform_fmt_on_save = 1
let g:terraform_completion_keys = 1
let g:terraform_registry_module_completion = 0

" ------------------------------------------------------------------
" NERDTree configuration
" ------------------------------------------------------------------

nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFocus<CR>

nnoremap <leader>n :NERDTreeFind<CR>

autocmd VimEnter * if argc() == 0 | NERDTree | endif
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

let g:NERDTreeAutoDeleteBuffer=1

