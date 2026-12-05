" VIM Configuration Profile

" Use the PowerLine plugin. install_powerline.sh installs it from apt
" (python3-powerline -> /usr/lib/python3/dist-packages); older setups that
" used `pip3 install --user` have it under ~/.local/lib/python3.X instead,
" so glob the Python version rather than hardcoding it (it changes with
" every Ubuntu release).
for s:powerline_bindings in split(glob('/usr/lib/python3/dist-packages/powerline/bindings/vim') . "\n" . glob($HOME . '/.local/lib/python3*/site-packages/powerline/bindings/vim'), '\n')
  execute 'set rtp+=' . s:powerline_bindings
endfor

" Always show statusline
set laststatus=2

" Use 256 colours (Use this setting only if your terminal supports 256 colours)
set t_Co=256

" Always show the command as it is being typed.
set showcmd

