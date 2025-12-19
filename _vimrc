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
set guioptions-=b

set complete=.,w,b,u,t,i,k
set completeopt=menu,menuone

let $DICT_DIR = $HOME . '/vimfiles/dicts'

augroup MyDictionaries
  autocmd!
  autocmd FileType html setlocal dictionary+=$DICT_DIR/html.dict,$DICT_DIR/css.dict,$DICT_DIR/js.dict
  
  autocmd FileType css setlocal dictionary+=$DICT_DIR/css.dict
  
  autocmd FileType javascript setlocal dictionary+=$DICT_DIR/js.dict
  
  autocmd FileType c setlocal dictionary+=$HOME/vimfiles/dicts/c.dict
augroup END

inoremap ( ()<Left>
inoremap { {}<Left>
inoremap [ []<Left>

function! SmartEnter()
  let l:prev = getline('.')[col('.') - 2]
  let l:next = getline('.')[col('.') - 1]

  if (l:prev == '{' && l:next == '}') ||
   \ (l:prev == '(' && l:next == ')') ||
   \ (l:prev == '[' && l:next == ']') ||
   \ (l:prev == '>' && l:next == '<')
    return "\<CR>\<Esc>O"
  endif

  return "\<CR>"
endfunction
inoremap <expr> <CR> SmartEnter()

function! SkipClose(char)
  let l:next = getline('.')[col('.') - 1]
  if l:next == a:char | return "\<Right>" | endif
  return a:char
endfunction
inoremap <expr> ) SkipClose(')')
inoremap <expr> } SkipClose('}')
inoremap <expr> ] SkipClose(']')

function! SmartQuote(char)
  let l:next = getline('.')[col('.') - 1]
  if l:next == a:char | return "\<Right>" | endif
  return a:char . a:char . "\<Left>"
endfunction
inoremap <expr> " SmartQuote('"')
inoremap <expr> ' SmartQuote("'")

function! HtmlCloseTag()
  let l:line = getline('.')
  let l:col = col('.')
  let l:char_before = l:line[l:col - 2]

  if l:char_before == '/'
    return ">"
  endif

  let l:tag = matchstr(l:line[:l:col-2], '<\zs[a-zA-Z0-9]\+\ze$')

  if l:tag != ''
    let l:back = len(l:tag) + 3
    return "></" . l:tag . ">" . repeat("\<Left>", l:back)
  endif

  return ">"
endfunction

autocmd FileType html inoremap <buffer> > <C-r>=HtmlCloseTag()<CR>
