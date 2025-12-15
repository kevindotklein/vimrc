syntax on
filetype plugin indent on

set backspace=indent,eol,start
set noerrorbells
set visualbell
set t_vb=

set autoindent
set smartindent
set cindent
set indentexpr=

set tabstop=2
set shiftwidth=2
set softtabstop=2
set expandtab
set scrolloff=5
set sidescrolloff=5
set number
set relativenumber

set nobackup
set nowritebackup
set noswapfile

set clipboard=unnamed

set guifontwide=
set guioptions-=b

set complete=.,w,b,u,t,i,k
set completeopt=menu,menuone

" auto pair
inoremap ( ()<Left>
inoremap { {}<Left>
inoremap [ []<Left>

function! SmartEnter()
  let l:prev = getline('.')[col('.') - 2]
  let l:next = getline('.')[col('.') - 1]

  if (l:prev == '{' && l:next == '}') ||
     \ (l:prev == '(' && l:next == ')') ||
     \ (l:prev == '[' && l:next == ']')
    return "\<CR>\<Esc>O"
  endif

  return "\<CR>"
endfunction
inoremap <expr> <CR> SmartEnter()

function! SkipClose(char)
  let l:next = getline('.')[col('.') - 1]

  if l:next == a:char
    return "\<Right>"
  endif

  return a:char
endfunction

inoremap <expr> ) SkipClose(')')
inoremap <expr> } SkipClose('}')
inoremap <expr> ] SkipClose(']')

function! SmartQuote(char)
  let l:next = getline('.')[col('.') - 1]

  if l:next == a:char
    return "\<Right>"
  endif

  return a:char . a:char . "\<Left>"
endfunction

inoremap <expr> " SmartQuote('"')
inoremap <expr> ' SmartQuote("'")

" c.dict
autocmd FileType c setlocal dictionary=$HOME/vimfiles/dicts/c.dict
""autocmd FileType c setlocal dictionary=./vimfiles/dicts/c.dict
