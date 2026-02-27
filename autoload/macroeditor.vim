function! macroeditor#OpenMacroEditorWindow(registername)
  let name = 'MacroEditor "@' . a:registername . '"'
  let bufnr = bufnr('^' . name . '$')
  if bufnr != -1
    let winnr = bufwinnr(bufnr)
    if winnr != -1
      execute winnr . 'wincmd w'
      return
    endif
  endif

  let height = 3
  execute height 'new ' . fnameescape(name)
  let b:registername = a:registername
  setlocal buftype=acwrite bufhidden=wipe noswapfile nobuflisted
  call setline(1, getreg(a:registername, 1, v:true))
  set nomodified
  augroup MacroEditor
    autocmd! * <buffer>
    autocmd BufWriteCmd <buffer> call setreg(b:registername, getline(1, '$'), getreginfo(b:registername).regtype) | set nomodified
  augroup END
endfunction
