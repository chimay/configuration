" vim: set filetype=vim :

" Neovide {{{1

" ---- see also <url:~/racine/config/edit/neovide/config.toml>

if exists("g:neovide")
	" ---- works but not when neovide tries to connect
	" ---- to an existing neovim server socket
	"set guifont=DejaVu\ Sans\ Mono:h12
	"set guifont=JetBrains\ Mono:h12
	"let g:neovide_scale_factor = 1.0
	"let g:neovide_opacity = 1.0
	"let g:neovide_normal_opacity = 1.0
	"let g:neovide_cursor_animation_length = 0.0
endif

" Generic {{{1

if ! exists('g:GuiLoaded')
	finish
endif

" ---- works with neovim-qt

" GuiFont DejaVu Sans Mono:h12
" GuiFont Fantasque Sans Mono:h14

" GuiFont Droid Sans Mono:h11
" GuiFont Fira Code:h11
" GuiFont Hermit:h11
" GuiFont Nimbus Mono PS:h12
" GuiFont monofur:h13

" GuiLinespace 0
" GuiScrollBar 0
" GuiTabline 0
" GuiPopupmenu 0
