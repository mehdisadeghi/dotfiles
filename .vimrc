" fzf's bundled vim plugin: try distro locations and the nix store path
" (resolve() follows the ~/.nix-profile / run/current-system symlinks)
for s:dir in ['/usr/share/vim/vimfiles', '/usr/share/vim-plugins/fzf', '/usr/share/doc/fzf/examples']
	if isdirectory(s:dir) | let &runtimepath .= ',' . s:dir | endif
endfor
let s:fzf = resolve(exepath('fzf'))
if !empty(s:fzf)
	let s:dir = fnamemodify(s:fzf, ':h:h') . '/share/vim-plugins/fzf'
	if isdirectory(s:dir) | let &runtimepath .= ',' . s:dir | endif
endif
unlet! s:dir s:fzf
syntax on

" Pane navigation
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>

" Use ctrl-[hjkl] to select the active split!
"nmap <silent> <c-k> :wincmd k<CR>
"nmap <silent> <c-j> :wincmd j<CR>
"nmap <silent> <c-h> :wincmd h<CR>
"nmap <silent> <c-l> :wincmd l<CR>

" Source vimrc in $CWD in a secure way
set exrc
set secure

set arabicshape!
let g:RightAlign_RightBorder = 80
imap <silent> <C-b>    <Plug>RightAlign
nmap <silent> <C-k>b    :RightAlign<CR>
vmap <silent> <C-k>b    :RightAlign<CR>

" Copy to system clipboard on Wayland
xnoremap <silent> <C-p> :w !wl-copy<CR><CR>
