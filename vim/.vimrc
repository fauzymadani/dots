set number
set relativenumber
syntax on
set nowrap
set termguicolors

set tabstop=2
set shiftwidth=2
set expandtab
set autoindent
set smartindent

set incsearch
set hlsearch
set ignorecase
set smartcase
set showmatch

set laststatus=2
set statusline=
set statusline+=\ %t
set statusline+=\ %m
set statusline+=%=
set statusline+=\ %{&fileformat}
set statusline+=\ %y
set statusline+=\ %l:%c
set statusline+=\ %p%%

" autocmd FileType cpp setlocal shiftwidth=4 tabstop=4 softtabstop=4

call plug#begin()

Plug 'tpope/vim-sensible'
Plug 'catppuccin/vim', { 'as': 'catppuccin' }
Plug 'kisom/eink.vim'
Plug 'rose-pine/vim'
Plug 'andreasvc/vim-256noir'
Plug 'nanotech/jellybeans.vim'
Plug 'TheNiteCoder/mountaineer.vim'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'airblade/vim-gitgutter'
Plug 'octol/vim-cpp-enhanced-highlight'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'justinmk/vim-sneak'
Plug 'mg979/vim-visual-multi', {'branch': 'master'}
Plug 'hachy/eva01.vim', { 'branch': 'main' }
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'davisssamuel/graphite.vim'
Plug 'sderev/alabaster.vim'

call plug#end()

let g:jellybeans_use_term_italics = 1

let g:UltiSnipsExpandTrigger = '<tab>'
let g:UltiSnipsJumpForwardTrigger = '<tab>'
let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'

colorscheme jellybeans

vnoremap <leader>y :w !wl-copy<CR><CR>
nnoremap <leader>p :r !wl-paste<CR>
nnoremap <leader>r :w<CR>:!g++ -std=c++17 -Wall -Wextra % -o /tmp/a.out && /tmp/a.out<CR>
nnoremap <leader>b :Git blame<CR>
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :Rg<CR>

command! -nargs=+ Cppman silent! call system("tmux display-popup -E cppman " . expand(<q-args>))
autocmd FileType cpp nnoremap <silent><buffer> K <Esc>:Cppman <cword><CR>

function! ToggleRelativeNumber()
    if &relativenumber
        set norelativenumber
    else
        set relativenumber
    endif
endfunction

nnoremap <leader>rn :call ToggleRelativeNumber()<CR>
