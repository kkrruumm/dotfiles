" i use this with drew devaults vim-classic
"
" plugins:
"   https://github.com/chrisbra/Colorizer
"   https://github.com/dense-analysis/ale
"   https://github.com/LunarWatcher/auto-pairs
"   https://github.com/junegunn/fzf.vim
"   https://github.com/Yggdroot/indentLine
"   https://github.com/airblade/vim-gitgutter.git
"   https://github.com/justinmk/vim-sneak

set nocompatible
filetype plugin indent on
syntax on

colorscheme bummer
set autoindent
set backspace=indent,eol,start
set hidden

set title

set viminfo='40,<50,s10,h,n~/.cache/.viminfo

set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set number
set cursorline
set fillchars+=eob:\ 

" reopen files at the last cursor position
augroup restore_cursor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") > 1 && line("'\"") <= line("$") && &ft !~# 'commit'
        \ |   exe 'normal! g`"'
        \ | endif
augroup END

" file switcher / recent files
nnoremap <C-p>f :Files<CR>
xnoremap <C-p>f <Esc>:Files<CR>
inoremap <C-p>f <C-o>:Files<CR>

nnoremap <C-p>r :History<CR>
xnoremap <C-p>r <Esc>:History<CR>
inoremap <C-p>r <C-o>:History<CR>

" word movement
nnoremap <C-Right> w
nnoremap <C-Left>  b
xnoremap <C-Right> w
xnoremap <C-Left>  b
inoremap <C-Right> <C-o>w
inoremap <C-Left>  <C-o>b

" block movement
nnoremap <C-Up>   {
nnoremap <C-Down> }
xnoremap <C-Up>   {
xnoremap <C-Down> }
inoremap <C-Up>   <C-o>{
inoremap <C-Down> <C-o>}

" system clipboard
xnoremap <C-c> "+y
nnoremap <C-v> "+p
inoremap <C-v> <C-r><C-o>+

" plugin settings
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_insert_leave = 0
let g:ale_lint_on_enter = 0
let g:ale_lint_on_save = 0
command! Lint ALELint
set updatetime=100 " this is for my gitgutter updates

let g:indentLine_showFirstIndentLevel = 1
let g:indent_guides_enable_on_vim_startup = 1
let g:indent_guides_guide_size = 1

set termguicolors
let g:colorizer_auto_filetype = 'css,html,lua,conf,vim'

" fuck off go
let g:go_recommended_style = 0

" spellcheck
" nnoremap <leader>se :setlocal spell spelllang=en_us<CR>
nnoremap <leader>sd :setlocal nospell<CR>
