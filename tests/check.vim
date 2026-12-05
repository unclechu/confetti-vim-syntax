set nocompatible
syntax on
let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
execute 'edit ' . fnameescape(s:root . '/tests/operators.confetti')
setlocal filetype=confetti
runtime! syntax/confetti.vim

function! s:assert_line_tokens(lnum, expected) abort
  let l:text = getline(a:lnum)
  let l:offset = 0
  let l:index = 0
  while 1
    let l:start = match(l:text, '\S\+', l:offset)
    if l:start < 0
      break
    endif
    let l:end = matchend(l:text, '\S\+', l:offset)
    let l:token = strpart(l:text, l:start, l:end - l:start)
    if l:index > 0
      let l:actual = synIDattr(synID(a:lnum, l:start + 1, 1), 'name')
      call assert_equal(a:expected, l:actual, 'line ' . a:lnum . ': ' . l:token)
    endif
    let l:index += 1
    let l:offset = l:end
  endwhile
endfunction

call s:assert_line_tokens(1, 'confettiOperator')
call s:assert_line_tokens(2, 'confettiOperator')
call s:assert_line_tokens(3, '')
call s:assert_line_tokens(4, 'confettiNumber')
call assert_equal('confettiString', synIDattr(synID(5, 9, 1), 'name'))
call assert_equal('confettiComment', synIDattr(synID(6, 12, 1), 'name'))
call assert_equal('confettiOperator', synIDattr(synID(7, 1, 1), 'name'))
call assert_equal('confettiOperator', synIDattr(synID(7, 6, 1), 'name'))

if !empty(v:errors)
  for error in v:errors
    echomsg error
  endfor
  cquit
endif
qa!
