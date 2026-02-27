function! macroeditor#OpenMacroEditorWindow(registername)
  let name = 'MacroEditor'
  if bufexists(name)
    echohl WarningMsg
    echom "One macro at a time:)"
    echohl None
    let win = bufwinnr(name)
    exe printf('%d . wincmd w', win)
    return
  endif
  let height = 3
  execute height 'new ' name
  let b:registername = a:registername
  setlocal bufhidden=wipe noswapfile nobuflisted
  call setline(1, getreg(a:registername, 1, v:true))
  set nomodified
  augroup MacroEditor
    au!
    au BufWriteCmd <buffer> call setreg(b:registername, getline(1, '$'), getreginfo(b:registername).regtype) | set nomodified
  augroup END
endfunction
