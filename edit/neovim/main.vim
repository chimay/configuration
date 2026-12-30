" vim: set filetype=vim :

" documentation {{{1

" ab = abbreviation
" au = autocmd

" norm = normal
" exe = execute

" fu = function

" setf = setfiletype

" sy = syntax
" hi = highlight

" Changements dans Neovim par rapport à Vim :

" - 'autoindent' is set by default
" - 'autoread' is set by default
" - 'backspace' defaults to "indent,eol,start"
" - 'complete' doesn't include "i"
" - 'display' defaults to "lastline"
" - 'encoding' defaults to "utf-8"
" - 'formatoptions' defaults to "tcqj"
" - 'history' defaults to 10000 (the maximum)
" - 'hlsearch' is set by default
" - 'incsearch' is set by default
" - 'langnoremap' is set by default
" - 'laststatus' defaults to 2 (statusline is always shown)
" - 'listchars' defaults to "tab:> ,trail:-,nbsp:+"
" - 'mouse' defaults to "a"
" - 'nocompatible' is always set
" - 'nrformats' defaults to "hex"
" - 'sessionoptions' doesn't include "options"
" - 'smarttab' is set by default
" - 'tabpagemax' defaults to 50
" - 'tags' defaults to "./tags;,tags"
" - 'ttyfast' is always set
" - 'viminfo' includes "!"
" - 'wildmenu' is set by default

" debug {{{1

" 	>= 1	When the shada file is read or written.
" 	>= 2	When a file is ":source"'ed.
" 	>= 5	Every searched tags file and include file.
" 	>= 8	Files for which a group of autocommands is executed.
" 	>= 9	Every executed autocommand.
" 	>= 12	Every executed function.
" 	>= 13	When an exception is thrown, caught, finished, or discarded.
" 	>= 14	Anything pending in a ":finally" clause.
" 	>= 15	Every executed Ex command (truncated at 200 characters).

"set verbose=9

"set verbosefile=~/Documents/neovim.log

" ------------------------------------

"  compatibility {{{1

"set cpoptions-=C

"  word chars {{{1

"set iskeyword=@,48-57,_,192-255
"set iskeyword=48-57,_,192-255

set iskeyword-=/,:,#,@,-

" internal pager {{{1

"set more

" ---- for ui2

" enter or g< to enter the ui2 pager

set messagesopt+=maxheight:50,pager:<CR>,timeout:4000

" insertion {{{1

" nostop = don’t stop at beginning of insert

set backspace=indent,eol,start

" cut, copy, paste {{{1

"set clipboard=

set clipboard=unnamedplus

"  environment {{{1

"  Chemins de recherche des fichiers {{{2

"set path=.,,
set path=.,,**

"  Chemins de recherche des répertoires {{{2

"set cdpath=,

"set cdpath+=~/racine
"set cdpath+=~

"  filesystem {{{1

"  Répertoire du fichier courant {{{2

" Se place dans le répertoire du fichier courant

" Voir aussi autocommand.vim

"set autochdir

"  Lecture / Écriture {{{2

"set autowrite				" Sauvegarde automatique des fichiers lors de navigation
							" dans les arguments, :stop, :suspend, :tag, :!, :make, ^],
							" ou quand un :buffer, ctrl-^, ^O, ^I ou une marque dirige vers un autre fichier

"set autowriteall			" Sauvegarde automatique des fichiers aussi pour :e, :enew, :q, :qall, :x, :recover

"set autoread

"  Sauvegardes {{{2

set backup

set backupdir=~/racine/varia/backup/neovim,.

set backupext=~

set writebackup

set backupskip=/tmp/*,/etc/*,mutt-*-*-*-*

" Patchmode {{{2

"set patchmode=.original

"  Fichier de récupération en cas de crash {{{2

set swapfile
set directory=~/racine/varia/autosave/neovim

"set noswapfile

" Fréquence de sauvegarde

set updatecount=100			" Nombre de caractères
set updatetime=12000		" Millisecondes

" undos {{{1

set undolevels=123
set undofile
set undoreload=12743
set undodir=~/racine/varia/undo/neovim,.

"  session {{{1

set sessionoptions=

" set sessionoptions+=blank
" set sessionoptions+=buffers
" set sessionoptions+=curdir
" set sessionoptions+=folds
" set sessionoptions+=globals
" set sessionoptions+=help
" set sessionoptions+=localoptions
" set sessionoptions+=options
" set sessionoptions+=resize
" set sessionoptions+=slash
" set sessionoptions+=tabpages
" set sessionoptions+=unix
" set sessionoptions+=winpos
" set sessionoptions+=winsize

"  encodage {{{1

setglobal fileencoding=utf-8
setglobal fileencodings=utf-8

" Digraph {{{2

" Disponible avec <C-K> char1 char2

" Cette option active l’accès au digraph par char1 <BS> char2

"set digraph

" Convertir les codes hexadécimaux de wikipédia en codes décimaux via
" par exemple : python -c "print 0x<code>"

" Alphabet phonétique {{{3

"dig ia 0592			" ɐ
"dig oo 0596			" ɔ
"dig ee 0601			" ə
"dig ep 0603			" ɛ
"dig in 0643			" ʃ
"dig zd 0658			" ʒ
"dig ER 0640			" ʀ
"dig Gn 0626			" ɲ
"dig Ng 0627			" ɳ
"dig uu 0613			" ɥ
"dig ?? 0660			" ʔ

" Divers {{{3

" dig -n 8208				" ‐
" dig -m 8211				" –

"dig ~~ 0771			" tilde supérieur

"  language {{{1

set spelllang=fr,en

set spellsuggest=best

"set imsearch
"set keymap=french-azerty

"  dictionary {{{1

" Complétion par dictionnaire et synonymes

" Dictionnaires {{{2

set dictionary+=~/racine/index/dict/spell/dictionnaire.txt
set dictionary+=~/racine/index/dict/spell/fr-classique+reforme1990.dic
set dictionary+=~/racine/index/dict/spell/en_GB.dic

" Thesaurus (synonymes) {{{2

" personal
set thesaurus+=~/racine/index/dict/spell/synonymes.txt
" french
set thesaurus+=~/racine/index/dict/spell/thes_fr.dat

" modes {{{1

set virtualedit=block,onemore
"set virtualedit=block,insert,onemore
"set virtualedit=all

set selection=inclusive

" Lignes d'instruction neovim dans les fichiers édités

set modeline
set modelines=7

" devices {{{1

"  Clavier {{{2

" Autorise le passage d'une ligne à l'autre avec les flèches

set whichwrap=<,>,[,],~,b,s,h,l

"  Son {{{2

set visualbell
set noerrorbells

"  Souris {{{2

set mouse=a
set mousefocus
set mousehide					" Cache le pointeur de souris lorsque l'on tape
set mousemodel=extend				" Clic droit modifie sélection
"set mousemodel=popup_setpos		" Clic droit menu

" Sélection {{{2

"set selectmode+=key
"set selectmode+=mouse

"set keymodel+=startsel
"set keymodel+=stopsel

" search {{{1

" Casse {{{2

" Ignore la casse

set ignorecase

" Recherche intelligente : ignore la casse sauf si
" des majuscules sont présentes dans le motif

set smartcase

" Grep {{{2

if executable('rg')
	set grepprg=rg\ --vimgrep\ --smart-case\ $*
	set grepformat=%f:%l:%c:%m
elseif executable('ag')
	set grepprg=ag\ --nocolor\ --vimgrep\ --smart-case\ $*
	set grepformat=%f:%l:%c:%m
elseif executable('ack')
	set grepprg=ack\ --nocolor\ --nogroup\ --column\ --smart-case\ $*
	set grepformat=%f:%l:%c:%m
elseif executable('grep')
	set grepprg=grep\ --line-number\ --ignore-case\ --no-messages\ $*\ /dev/null
	set grepformat=%f:%l:%m,%f:%l%m,%f\ \ %l%m
else
	set grepprg=internal
endif

" completion {{{1

" Fichiers à ignorer {{{2

set wildignore=
set wildignore+=*/.git/*,*/.hg/*,*/.bzr/*,*/_darcs/*,*/.svn/*
set wildignore+=*.pyc,*.elc,*.zwc
set wildignore+=*.aux,*.maf,*.toc,*.ptc*,*.mtc*
set wildignore+=*.png,*.jpg,*.gif
set wildignore+=*.wav,*.flac,*.ogg,*.mp3
set wildignore+=*.pdf,*.svg

set suffixes=.bak,~,.o,.h,.info,.swp,.obj

" Casse {{{2

set wildignorecase

"  Complétion en mode insertion {{{2

"set completeopt=menuone,preview
"set completeopt=menuone,longest

"set completeopt=menu
set completeopt=menu,popup

set pumheight=12

" -- set completeopt+=noselect
" -- interesting for autocomplete,
" -- annoying for standard one
" -- see <url:lua/plugin/native.lua#tn=vim.opt.completeopt:append>

set completeopt-=noselect

" Compléter par quoi lors d'un ctrl-n/p ? {{{3

"    This option specifies how keyword completion works
"	when CTRL-P or CTRL-N are used.  It is also used for whole-line
"	completion |i_CTRL-X_CTRL-L|.  It indicates the type of completion
"	and the places to scan.  It is a comma separated list of flags:
"
"	.	scan the current buffer ('wrapscan' is ignored)
"	w	scan buffers from other windows
"	b	scan other loaded buffers that are in the buffer list
"	u	scan the unloaded buffers that are in the buffer list
"	U	scan the buffers that are not in the buffer list
"	k	scan the files given with the 'dictionary' option
"	kspell  use the currently active spell checking |spell|
"	k{dict}	scan the file {dict}.  Several "k" flags can be given,
"		patterns are valid too.  For example: :set cpt=k/usr/dict/*,k~/spanish
"	s	scan the files given with the 'thesaurus' option
"	s{tsr}	scan the file {tsr}.  Several "s" flags can be given, patterns
"		are valid too.
"	i	scan current and included files
"	d	scan current and included files for defined name or macro
"	]	tag completion
"	t	same as "]"

" set complete=.,w,b,u,U,
" 			\s~/racine/index/dict/spell/synonymes.txt,
" 			\k~/racine/index/dict/spell/fr-classique+reforme1990.dic,
" 			\k~/racine/index/dict/spell/en_GB.dic,
" 			\t,i,d

set complete=.,b,u,U,i,d
" use c-x c-k for dictionary and c-x c-t for thesaurus

" Casse intelligente pour les complétions {{{3

set infercase

"  Omnicomplétion {{{3

" ---- see autocommand.vim

"set omnifunc=syntaxcomplete#Complete

" Complétion personalisée, gérée par certains plugins comme neocomplete

"set completefunc=

"  Complétion dans la ligne de commande {{{2

set wildchar=<tab>

" set wildcharm=<C-Z>
set wildcharm=<tab>

set wildoptions=pum,tagfile

" Wildmode {{{3

" 'wildmode' 'wim'	string	neovim default: "full")
" 			global
" 			{not in Vi}
" 	Completion mode that is used for the character specified with
" 	'wildchar'.  It is a comma separated list of up to four parts.  Each
" 	part specifies what to do for each consecutive use of 'wildchar'.  The
" 	first part specifies the behavior for the first use of 'wildchar',
" 	The second part for the second use, etc.
" 	These are the possible values for each part:
" 	""				Complete only the first match.
" 	"full"			Complete the next full match.  After the last match,
" 					the original string is used and then the first match again.
" 	"longest"		Complete till longest common string.  If this doesn't
" 					result in a longer string, use the next part.
" 	"longest:full"	Like "longest", but also start 'wildmenu' if it is enabled.
" 	"list"			When more than one match, list all matches.
" 	"list:full"		When more than one match, list all matches and
" 					complete first match.
" 	"list:longest"	When more than one match, list all matches and
" 					complete till longest common string.

"set wildmode=longest,full

set wildmode=full

" text formatting {{{1

set textwidth=72
set wrapmargin=7

set nojoinspaces

set formatoptions+=t
set formatoptions+=c
set formatoptions+=q
set formatoptions+=j

set formatoptions+=b
set formatoptions+=l
set formatoptions+=1
set formatoptions+=r
set formatoptions+=n

set formatexpr=

" Rien, fmt, par, ...

set formatprg=fmt
"set formatprg=par\ -w85rjq

" indentation {{{1

" Tabulation {{{2

" Largeur d'une tabulation

set tabstop=4
set softtabstop=4
set shiftwidth=4
set noexpandtab
set nosmarttab

" Indentation {{{2

" Indentation calquée sur la ligne précédente et des caractères clef

set smartindent

" Contrôle

set indentkeys=!^F,*<Return>,:,o,O,{,0=},0=#,e,=fi,=esac,=done

" Indentation à la C

set cindent

"set cinkeys=0{,0},0),:,0#,!^F,o,O,e

" Indentation basée sur l’évaluation d’une expression

"set indentexpr=

" folding {{{1

"  Options {{{2

set foldenable

" Nombre minimum de lignes

set foldminlines=1

" Nombre de niveaux visibles

set foldlevel=0

"set foldlevelstart=0

" Ouverture automatique

" Commandes ouvrant automatiquement un pli

" set foldopen=all

set foldopen=block,hor,insert,jump,mark,percent,quickfix,search,tag,undo

" Fermeture automatique

" Si curseur en-dehors et > à foldlevel

" set foldclose=all

" Nombre de colonnes pour afficher l'arborescence

set foldcolumn=7

" Titre des textes pliés

set foldtext=library#folding_text()

"  Méthode des marqueurs {{{2

set foldmethod=marker
set foldmarker={{{,}}}

" buffers {{{1

" Autorise les fichiers modifiés à être cachés

set hidden
set bufhidden=hide

" Demande si il faut sauver un buffer avant de le cacher

"set confirm

" tabs, tabpages (onglets) {{{1

" Barre d'onglets {{{2

" managed by wheel
"set tabline=%!library#tabline()

"set guitablabel=%N\ %t\ %m

" 0: never
" 1: only if there are at least two tab pages
" 2: always

set showtabline=1

"  Regarder les onglets quand on change de tampon

set switchbuf=usetab

"  Maximum d’onglets ouverts

set tabpagemax=30

" diff between files {{{1

set diffopt=filler,context:4,vertical,foldcolumn:2

" tags (labels, etiquettes) {{{1

" Voir autocommand.vim

"set tags=./tags,tags

"set tags=./tags,./TAGS,tags,TAGS

" compilation {{{1

set makeprg=make

set makeef=
" set makeef='make-errors-##'

" maps {{{1

" Idées de touches pour maps / préfixes de maps {{{2

" ’ : non utilisé
" ` : map ' = `

" <cr> = <enter>
" <s-cr>
" <m-cr>
" <c-cr>

" <m-!>
" <c-!>

" <m-$>
" <c-$>

" <m-=>
" <c-=>

" <space>
" <s-space>
" <m-space>
" <c-space>

" <tab>
" <s-tab>
" <m-tab>
" <c-tab>

" <bs> = backspace
" <s-bs>
" <m-bs>
" <c-bs>

" <Bar> = |
" <Bslash> = \

" <Bar> = |
" <Bslash> = \

" <m-_>
" <c-_>

" altgr-...

" Mapping with Meta/Alt key {{{3

" Xterm, by default, sets eightBitInput to true, meaning that the eighth
" bit is set for meta characters (combinations with the Alt key, for
" instance). Not all terminals have this feature enabled by default, and
" therefore work differently (they send an Esc before the character key).
"
" So for the xterm, with enables the eight bit, you can just do
"something like:
"
" map <m-a> ggVG
"
" However, with a terminal that is in 7 bit mode, you have to do this:
"
" set <m-a> = ^[a map <m-a> ggVG " the ^[ is an Esc char that comes
" before the 'a' In most default configs, ^[a may be typed by pressing
" first <C-v>, then <M-a>

" conventions {{{3

" leader = \ = <bslash> : generic maps, classed by prefixes
"
" m,c,d-letter : often used keys
"
" | = <bar> : often used plugins maps
"
" space, m-space : wheel
" tab, s-tab, m-tab, backspace : organ
"
" f9 : misc non plugins maps
" f10 : edit maps
" f11 : non often used plugins maps

"  Options {{{2

" Temps (en millisecondes)
" avant de considérer un map ambigu comme complet

set timeout

set timeoutlen=1572

set ttimeout

set ttimeoutlen=50

" Préfixe pour les plugins {{{2

" Remarque : certains mapleaders comme <
" causent des problèmes avec l’indentation <<

let g:mapleader="\\"
let g:maplocalleader="_"

" let mapleader="\<d-,>"
" let maplocalleader="\<d-,>"

" help {{{2

nnoremap <f1> :tab help<space>
nnoremap <s-f1> <cmd>tab help quickref<cr>
nnoremap <m-f1> <cmd>tab help user-manual<cr>
nnoremap <c-s-f1> <cmd>tab help helphelp<cr>
nnoremap <c-f1> <cmd>call library#toggle_help_filetype()<cr>
inoremap <c-f1> <cmd>call library#toggle_help_filetype()<cr>
vnoremap <c-f1> <cmd>call library#toggle_help_filetype()<cr>

" -- plain K is taken by lsp
nnoremap gK <cmd>call library#help_cword()<cr>

nnoremap <leader>hh :tab help<space>
nnoremap <leader>hg :tab helpgrep<space>
nnoremap <leader>hq <cmd>tab help quickref<cr>
nnoremap <leader>hu <cmd>tab help user-manual<cr>
nnoremap <leader>hh <cmd>tab help helphelp<cr>
nnoremap <leader>hk <cmd>call library#help_cword()<cr>
nnoremap <leader>hf <cmd>call library#toggle_help_filetype()<cr>
nnoremap <leader>ht <cmd>call library#helptags()<cr>
nnoremap <leader>hm <cmd>call library#manual()<cr>

nnoremap <s-bs> <c-t>

"nnoremap K K<c-w>T

" does not work
"nnoremap K <cmd>tab normal! K<cr>

" manuals pages {{{2

nnoremap gm <cmd>call library#manual()<cr>

" self {{{2

nnoremap <m-m> <cmd>messages<cr>
nnoremap <m-o> g<lt>

nnoremap <f9>m <cmd>messages<cr>
nnoremap <f9>o g<lt>

nnoremap <leader>vm <cmd>messages<cr>

" quit {{{2

nnoremap ZW <cmd>quit<cr>

nnoremap ZD <cmd>detach<cr>
nnoremap ZS <cmd>call library#current_server_socket()<cr>

nnoremap ZZ <cmd>qall<cr>
nnoremap ZQ <cmd>qall!<cr>

" files {{{2

nnoremap <kEnter> <cmd>call library#write_all()<cr>

"command! -nargs=? -complete=filetype EditSyntaxPlugin call library#edit_syntax_plugin(<f-args>)

nnoremap <leader>ec <cmd>call library#edit_cronos()<cr>
nnoremap <leader>ed <cmd>call library#edit_dream()<cr>
nnoremap <leader>ee <cmd>call library#edit_in_current_file_subtree()<cr>
nnoremap <leader>eE <cmd>edit!<cr>
nnoremap <leader>ef <cmd>call library#edit_fix()<cr>
nnoremap <leader>eg <cmd>call library#edit_attic()<cr>
nnoremap <leader>el <cmd>call library#edit_ship_log()<cr>
nnoremap <leader>em <cmd>call library#edit_minisnip_file()<cr>
nnoremap <leader>en <cmd>new <bar> only<cr>
nnoremap <leader>er <cmd>call library#read_in_current_file_subtree()<cr>
nnoremap <leader>eR <cmd>call library#toggle_readonly()<cr>
nnoremap <leader>es <cmd>call library#edit_syntax_plugin()<cr>
nnoremap <leader>et <cmd>call library#edit_tasks()<cr>
nnoremap <leader>ev <cmd>call library#edit_myvimrc()<cr>

nnoremap <leader>oh <cmd>call library#orgmode_make_html()<cr>
nnoremap <leader>oH <cmd>call library#orgmode_gen_html()<cr>

nnoremap <leader>£p <cmd>call library#latex_make_pdf()<cr>
nnoremap <leader>£P <cmd>call library#latex_gen_pdf()<cr>
nnoremap <leader>£s <cmd>call library#latex_make_svg()<cr>
nnoremap <leader>£S <cmd>call library#latex_gen_svg()<cr>

nnoremap <leader>µm <cmd>call library#lilypond_make_midi()<cr>
nnoremap <leader>µp <cmd>call library#lilypond_make_display_pdf()<cr>
nnoremap <leader>µo <cmd>call library#lilypond_make_ogg()<cr>
nnoremap <leader>µM <cmd>call library#lilypond_gen_midi()<cr>
nnoremap <leader>µP <cmd>call library#lilypond_gen_display_pdf()<cr>
nnoremap <leader>µO <cmd>call library#lilypond_gen_ogg()<cr>

nnoremap <leader>f :find<space>

" Fichier courant aussi disponible dans le registre %
" Fichier alternatif aussi disponible dans le registre #

nnoremap <C-G> <cmd>let @+ = expand("%:p:~")<cr>2<C-G>

nnoremap <f5><f5> <cmd>call library#source_current_file()<cr>

nnoremap <f10>v <cmd>call library#edit_myvimrc()<cr>
nnoremap <f10>R <cmd>call library#toggle_readonly()<cr>
nnoremap <f10>n <cmd>new <bar> only<cr>
nnoremap <f10>e <cmd>call library#edit_in_current_file_subtree()<cr>
nnoremap <f10>r <cmd>call library#read_in_current_file_subtree()<cr>
nnoremap <f10>x <cmd>call library#chmodexec()<cr>

nnoremap <f10>g <cmd>call library#edit_attic()<cr>
nnoremap <f10>c <cmd>call library#edit_cronos()<cr>
nnoremap <f10>d <cmd>call library#edit_dream()<cr>
nnoremap <f10>f <cmd>call library#edit_fix()<cr>
nnoremap <f10>l <cmd>call library#edit_ship_log()<cr>
nnoremap <f10>s <cmd>call library#edit_syntax_plugin()<cr>
nnoremap <f10>t <cmd>call library#edit_tasks()<cr>
nnoremap <f10>m <cmd>call library#edit_minisnip_file()<cr>

" org mode
nnoremap <f6>h <cmd>call library#orgmode_make_html()<cr>
nnoremap <f6>H <cmd>call library#orgmode_gen_html()<cr>

" latex
nnoremap <f7>p <cmd>call library#latex_make_pdf()<cr>
nnoremap <f7>P <cmd>call library#latex_gen_pdf()<cr>
nnoremap <f7>s <cmd>call library#latex_make_svg()<cr>
nnoremap <f7>S <cmd>call library#latex_gen_svg()<cr>

" lilypond
nnoremap <f8>m <cmd>call library#lilypond_make_midi()<cr>
nnoremap <f8>p <cmd>call library#lilypond_make_display_pdf()<cr>
nnoremap <f8>o <cmd>call library#lilypond_make_ogg()<cr>
nnoremap <f8>M <cmd>call library#lilypond_gen_midi()<cr>
nnoremap <f8>P <cmd>call library#lilypond_gen_display_pdf()<cr>
nnoremap <f8>O <cmd>call library#lilypond_gen_ogg()<cr>

" buffers (tampons) {{{2

nnoremap <leader>bb :buffer<space>
nnoremap <leader>bp <cmd>bprevious<cr>
nnoremap <leader>bn <cmd>bnext<cr>
nnoremap <leader>b^ <cmd>bfirst<cr>
nnoremap <leader>b$ <cmd>blast<cr>
nnoremap <leader>bd <cmd>bdelete<cr>
nnoremap <leader>bD <cmd>bwipe!<cr>
nnoremap <leader>bw <cmd>call library#write_all()<cr>

" -- wipe buffer
nnoremap <s-m-w> <cmd>bwipe!<cr>
" -- wipe alternate buffer
nnoremap <c-m-w> <cmd>bwipe! #<cr>
" -- wipe all buffers
"nnoremap <m-s-w> <cmd>%bwipe<cr>

" file arguments {{{2

nnoremap <leader>ap <cmd>previous<cr>
nnoremap <leader>an <cmd>next<cr>
nnoremap <leader>a^ <cmd>first<cr>
nnoremap <leader>a$ <cmd>last<cr>

" windows (fenêtres) {{{2

" see paquets/preload.vim : vim-tmux-navigator
"
"nnoremap <c-left> <c-w>h
"nnoremap <c-down> <c-w>j
"nnoremap <c-up> <c-w>k
"nnoremap <c-right> <c-w>l

nnoremap <c-s-down> <cmd>resize +5<cr>
nnoremap <c-s-up> <cmd>resize -5<cr>
nnoremap <c-s-right> <cmd>vertical resize +5<cr>
nnoremap <c-s-left> <cmd>vertical resize -5<cr>

nnoremap <leader>w= <cmd>wincmd =<cr>
nnoremap <leader>w<bar> <cmd>wincmd <bar><cr>
nnoremap <leader>w- <cmd>wincmd _<cr>
nnoremap <leader>wp <cmd>call library#win2prev_tab()<cr>
nnoremap <leader>wn <cmd>call library#win2next_tab()<cr>

" tabs, tabpages (onglets) {{{2

nnoremap <c-pageup> gT
nnoremap <c-pagedown> gt

nnoremap <c-home> <cmd>tabfirst<cr>
nnoremap <c-end> <cmd>tablast<cr>

nnoremap <s-pageup> <cmd>tabmove -1<cr>
nnoremap <s-pagedown> <cmd>tabmove +1<cr>

nnoremap <s-home> <cmd>tabmove 0<cr>
nnoremap <s-end> <cmd>tabmove $<cr>

" ---- builtin c-t is remapped to s-bs
nnoremap <c-t> <cmd>tabnew<cr>

nnoremap <leader>tt <cmd>tabnew<cr>
nnoremap <leader>tc <cmd>tabclose<cr>
nnoremap <leader>tn <cmd>tabnext<cr>
nnoremap <leader>tp <cmd>tabprevious<cr>
nnoremap <leader>t^ <cmd>tabfirst<cr>
nnoremap <leader>t$ <cmd>tablast<cr>
nnoremap <leader>te :tabedit<space>
nnoremap <leader>t= <cmd>library#equal_windows()<cr>

" old files {{{2

" Fichiers dont une marque est présente dans shada

" remplacé par fzf lua

"nnoremap <m-o> <cmd>browse oldfiles<cr>

" move & copy {{{2

" Début & Fin de fichier {{{3

nnoremap gg gg0
nnoremap G G$

" Pages {{{3

nnoremap <PageUp> <C-B>
nnoremap <PageDown> <C-F>

" Lignes {{{3

nnoremap <silent> j <cmd>call library#wrap_down()<cr>
nnoremap <silent> k <cmd>call library#wrap_up()<cr>
nnoremap <silent> <up> <cmd>call library#wrap_up()<cr>
nnoremap <silent> <down> <cmd>call library#wrap_down()<cr>

" Lignes-écran {{{3

nnoremap + gj
nnoremap - gk

nnoremap <kplus> gj
nnoremap <kminus> gk

inoremap <S-Up> <C-o>gk
inoremap <S-Down> <C-o>gj

" Indentation {{{3

" Better indenting in visual mode

vnoremap <lt> <lt>gv
vnoremap > >gv

" Déplacement de lignes {{{3

nnoremap <m-j> <cmd>move .+1<cr>==
nnoremap <m-k> <cmd>move .-2<cr>==

vnoremap <m-j> :move '>+1<cr>gv=gv
vnoremap <m-k> :move '<lt>-2<cr>gv=gv

nnoremap J mzJ`z

" signets {{{3

" ` = ' : plus pratique sur les claviers be, fr

nnoremap ' `

" search & replace {{{2

nnoremap n nzzzv
nnoremap N Nzzzv

" ---- conflict with completion ?

"nnoremap <c-n> <cmd>cnext<cr>
"nnoremap <c-p> <cmd>cprevious<cr>

" next word like this with another cursor
"nnoremap # Q*

nnoremap <m-r> :%substitute///g<left><left><left>
vnoremap <m-r> :substitute///g<left><left><left>

nnoremap <leader>sw <cmd>call library#search_word()<cr>
nnoremap <leader>sr <cmd>call library#search_and_replace_word()<cr>
nnoremap <leader>sm <cmd>call library#search_and_multicursor()<cr>

nnoremap <leader>gg <cmd>call library#grep_in_current_file_dir()<cr>
nnoremap <leader>gG <cmd>call library#grep()<cr>
nnoremap <leader>gw <cmd>call library#grep_word_in_current_file_dir()<cr>
nnoremap <leader>gW <cmd>call library#grep_word()<cr>
nnoremap <leader>gm <cmd>call library#grep_and_multicursor()<cr>

nnoremap <leader>qo <cmd>copen<cr>
nnoremap <leader>qc <cmd>cclose<cr>
nnoremap <leader>qp <cmd>cprevious<cr>
nnoremap <leader>qn <cmd>cnext<cr>
nnoremap <leader>qb <cmd>cpfile<cr>
nnoremap <leader>qf <cmd>cnfile<cr>

nnoremap <leader>LO <cmd>lopen<cr>
nnoremap <leader>LC <cmd>lclose<cr>
nnoremap <leader>LP <cmd>lprevious<cr>
nnoremap <leader>LN <cmd>lnext<cr>
nnoremap <leader>LB <cmd>lpfile<cr>
nnoremap <leader>LF <cmd>lnfile<cr>

" Plus besoin avec xcape
"nnoremap ’ /

nnoremap <f9>s <cmd>call library#search_word()<cr>
nnoremap <f9>r <cmd>call library#search_and_replace_word()<cr>

"  Copier / Coller {{{2

"  Copie jusqu'à la fin de la ligne pour rester consistant avec D et C

" by default in neovim
"nnoremap Y y$

" Comme dans les Xterm

" c-insert = yank
" s-insert = paste

nnoremap <C-Insert> ^"+y$
vnoremap <C-Insert> "+y
inoremap <C-Insert> <esc>l"+y$ha

nnoremap <C-Delete> ^d$
vnoremap <C-Delete> "+d
inoremap <C-Delete> <esc>l"+d$ha

nnoremap <C-S-Insert> ggyG''

nnoremap <C-S-Delete> ggdG

nnoremap <silent> <S-Insert> "+p
vnoremap <silent> <S-Insert> c<C-R>+
snoremap <silent> <S-Insert> <C-R>+
inoremap <silent> <S-Insert> <C-R>+
cnoremap <silent> <S-Insert> <C-R>+

" noremap <S-Insert> <MiddleMouse>

command! -nargs=1 GlobalYank :call library#global_yank(<q-args>, 'a')<cr>
command! -nargs=1 GlobalDelete :call library#global_delete(<q-args>, 'a')<cr>

nnoremap <leader>=y :GlobalYank<space>
nnoremap <leader>=d :GlobalDelete<space>

 "  Annulation {{{2

inoremap <c-z> <cmd>undo<cr>
inoremap <m-z> <cmd>redo<cr>

" <C-G>u entame un nouvel atome d'undo

inoremap <m-u> <c-g>u

" by default in neovim
"inoremap <C-U> <C-G>u<C-U>
"inoremap <C-W> <C-G>u<C-W>

"  Pliage {{{2

nnoremap ]] ]z
nnoremap [[ [z

nnoremap ]f ]]
nnoremap [f [[

nnoremap zo zCzO

" Insertion {{{2

" Date
inoremap <m-d> <c-r>=strftime("%d %b %Y")<cr>
inoremap <d-d> <c-r>=strftime("%a %d %b %Y")<cr>

"  Complétion {{{2

inoremap <expr> <tab> library#smart_tab()
inoremap <expr> <s-tab> library#smart_shift_tab()
inoremap <c-tab> <c-x><c-o>

" ---- default is ok
"
"inoremap <expr> <up> library#smart_up()
"inoremap <expr> <down> library#smart_down()

cnoremap <expr> <s-tab> library#smart_shift_tab()

inoremap <expr> <PageUp> library#smart_up(7)
inoremap <expr> <PageDown> library#smart_down(7)

cnoremap <m-p> <up>
cnoremap <m-n> <down>

cnoremap <expr> <up> library#smart_up()
cnoremap <expr> <down> library#smart_down()

cnoremap <expr> <PageUp> library#smart_up(7)
cnoremap <expr> <PageDown> library#smart_down(7)

" insère tous
cnoremap <C-X><C-A> <C-A>
" affiche les candidats
cnoremap <C-X><C-D> <C-D>
" insère le plus long
cnoremap <C-X><C-L> <C-L>

" Ligne de commande ex {{{2

" Déplacement {{{3

" Mot suivant / précédent

cnoremap <m-b> <C-Left>
cnoremap <m-f> <C-Right>

" Vers début de ligne

cnoremap <C-A> <C-B>

" Remplacer la ligne par le résultat d’une expression {{{3

"cnoremap <C-@> <C-\>e

" Insérer un élément {{{3

" Répertoire du fichier courant

cnoremap <m-,> <c-r>=expand('%:p:h') . '/'<cr>

" Effacer {{{3

cmap <m-d> <c-right><c-w>

" Mode ex {{{3

" Q is needed for multicursors

"nnoremap QQ gQ

" Ligne ou sélection courante {{{3

" Comme commande ex

nnoremap <m-:> <cmd>execute getline(".")<CR>
vnoremap <m-:> <cmd>call library#execute_visual_lines()<CR>

nnoremap <m-;> <cmd>.lua<cr>
vnoremap <m-;> :lua<cr>

" Comme commande externe

nnoremap <m-!> <cmd>exe '!'.getline('.')<CR>

" Pavé numérique {{{2

" used for :wa
" nmap <kEnter> <Enter>

nmap <k0> 0
nmap <k1> 1
nmap <k2> 2
nmap <k3> 3
nmap <k4> 4
nmap <k5> 5
nmap <k6> 6
nmap <k7> 7
nmap <k8> 8
nmap <k9> 9

" formattage des paragraphes {{{2

nnoremap <m-q> gqap

" display {{{2

" ---- see also <url:~/racine/config/edit/neovim/paquet/preload.vim#tn=c-l>

"nnoremap <c-l> <cmd>call library#smart_ctrl_l()<cr>
vnoremap <c-l> <esc>

" clear search hl, multi cursor
"nnoremap <esc> <cmd>nohlsearch<cr>

nnoremap <leader>dc <cmd>set cursorline!<cr>
nnoremap <leader>dw <cmd>set wrap!<cr>
nnoremap <leader>dl <cmd>call library#toggle_relative_linum()<cr>
nnoremap <leader>df <cmd>set guifont=*<cr>
nnoremap <leader>dF :GuiFont DejaVu Sans Mono:h12
nnoremap <leader>d: :set cmdheight=
nnoremap <leader>dh <cmd>echomsg library#highlight_group()<cr>
nnoremap <leader>di <cmd>Inspect<cr>
nnoremap <leader>dt <cmd>InspectTree<cr>

nnoremap <f9>h <cmd>echo library#highlight_group()<cr>
" for treesitter
nnoremap <f9>i <cmd>Inspect<cr>
nnoremap <f9>t <cmd>InspectTree<cr>

" Numérotation des lignes {{{3

nnoremap <silent> <D-l> <cmd>call library#toggle_relative_linum()<cr>

" cursor {{{3

" multiple {{{4

" -- another cursor
nnoremap <tab> Q
" -- a cursor per line selected
vnoremap <tab> Q

" Fonte de caractères {{{3

" chiffrement {{{3

nnoremap <leader>xx <cmd>call library#text_to_password()<cr>
nnoremap <leader>xX <cmd>call library#password_to_text()<cr>

" tags {{{2

nnoremap <leader>Tt :tjump /
nnoremap <leader>Tj :tab tjump /

" coding {{{2

nnoremap <leader>le <cmd>lsp enable<cr>
nnoremap <leader>ld <cmd>lsp disable<cr>

" commands {{{2

nnoremap <leader>$$ <cmd>call library#terminal()<cr>
nnoremap <leader>$m :make -k<space>
nnoremap <leader>$l <cmd>! ls -l<cr>

" commands that modifies the current file or buffer

nnoremap <leader>!x <cmd>call library#chmodexec()<cr>
nnoremap <leader>!s <cmd>%! sort<cr>

" plugins manager {{{2

" ---- without the !, you have to :write the plugin special buffer
" ---- to confirm
nnoremap <leader>pu <cmd>packupdate<cr>
nnoremap <leader>pa :packadd<space>
nnoremap <leader>pd :packdel!<space>
nnoremap <leader>pl <cmd>packloadall<cr>

nnoremap <f12>u <cmd>packupdate<cr>
nnoremap <f12>a :packadd<space>
nnoremap <f12>d :packdel!<space>
nnoremap <f12>l <cmd>packloadall<cr>
nnoremap <f12>t <cmd>TSUpdate<cr>
nnoremap <f12>m <cmd>Mason<cr>

" Émulateur de terminal {{{2

" -- see also <url:~/racine/config/edit/neovim/lua/plugin/native.lua#tn=-- iron>

nnoremap <c-!> <cmd>call library#terminal()<cr>

" Passer en mode normal

" En référence à Ctrl-Q / Ctrl-S

tnoremap <D-n> <C-\><C-n>
tnoremap <D-v> <C-\><C-n>
tnoremap <D-i> <C-\><C-n>

tnoremap <D-^> <C-\><C-n><C-^>

tnoremap <m-tab> <C-\><C-n><C-W>w

tnoremap <D-w> <C-\><C-n><C-W>w

tnoremap <D-h> <C-\><C-n><C-W><Left>
tnoremap <D-j> <C-\><C-n><C-W><Down>
tnoremap <D-k> <C-\><C-n><C-W><Up>
tnoremap <D-l> <C-\><C-n><C-W><Right>

" abbreviations {{{1

" Abréviations {{{2

"iab cad c’est-à-dire

"iab dd <c-r>=strftime("%H : %M %a %d %b %Y")<cr>

" Remplacé par le plugin cmdalias

"cab hh tab help
"cab dd <c-r>=strftime("[=] %A %d %B %Y  (o) %H : %M : %S  %z")<cr>

" Fautes de frappe courantes {{{2

iab totu tout
iab sosu sous

" display {{{1

"  Lignes {{{2

" Numérotation

set number

"set relativenumber

" Espacement

set linespace=0

" Longues lignes occupent :
" - plusieurs lignes (wrap) écran ou
" - une seule (nowrap)

set wrap

" Coupe aux caractères donnés par breakat

set linebreak
set showbreak=┅
set showbreak=↪
set breakat=" ^I!@*-+;:,./?"

"  Caractères non imprimables {{{2

"set display+=uhex

"  Mise en évidence {{{2

" Souligne une colonne après textwidth

"if exists("&colorcolumn")
	"set colorcolumn=+1
"endif

"  Correspondances {{{2

set matchpairs=(:),{:},[:],<:>

" Affiche les correspondances entre
" (), [], {}, ...

set showmatch

" Fréquence de showmatch

set matchtime=7

"  Défilement {{{2

" Nombre de lignes qui défilent lors d’un <C-U> <C-D>

set scroll=12

" Nombre minimal de colonnes qui défilent

set sidescroll=3

" Minimum de lignes visibles à l'écran
" au-dessus et en-dessous du curseur

set scrolloff=3

" Minimum de colonnes visibles à l'écran
" à gauche et à droite du curseur

set sidescrolloff=5

" Saut lorsque le curseur dépasse les limites hauts / bas

set scrolljump=1

"  Tabulation et espaces de fin de lignes {{{2

" non breakable space : ctrl-k puis <space><space>

set list

set listchars=

"set listchars+=tab:>\ ,nbsp:▒
"set listchars+=tab:>\ ,nbsp:‗

set listchars+=tab:>\ ,nbsp:_
set listchars+=precedes:❮,extends:❯
set listchars+=conceal:Δ

"  Curseur {{{2

" Essaye de garder le curseur dans la même colonne
" quand on change de ligne

set nostartofline

" Mets en évidence la ligne courante

"set cursorline

" Mets en évidence la colonne courante

"set cursorcolumn

set guicursor=
			\n:block-Cursor/lCursor,
			\v:block-vCursor,
			\i:ver25-iCursor,
			\o:hor50-Cursor-blinkwait100-blinkon700-blinkoff700,
			\r:hor15-iCursor,
			\c:block-Cursor,
			\ci:ver25,
			\cr:hor25,
			\sm:block

set termguicolors

" Mise en évidence {{{2

"set colorcolumn=+1

" Splits {{{2

set splitbelow
set splitright

"  Messages {{{2

" Rapport à partir de N lignes modifiées,
" autrement dit tout le temps si N = 0

set report=0

" Messages courts

set shortmess=
"set shortmess=a

set showmode

"  Barre de statut {{{2

" Affiche la position du curseur ligne, colonne

set ruler

" Affiche les commandes incomplètes

set showcmd

" Affiche une barre de statut en bas de l'écran

" The value of this option influences when the last window will have a
" status line:
"  	0: never
"  	1: only if there are at least two windows
"  	2: always
"  	3: always and ONLY the last window
"	   common status line for all windows
set laststatus=3

set statusline=
"set statusline+=%#statut#
set statusline+=\ %.43F
set statusline+=%(\ %m%)
set statusline+=%(\ %r%)
set statusline+=\ \ buf\ %n
set statusline+=\ \ win\ %{winnr()}/%{win_getid()}
set statusline+=%(%a%)
set statusline+=\ \ %(%{(&filetype==\"\"?\"\":\"ft\")}\ %Y\ %)
set statusline+=\ \ enc\ %{(&fenc==\"\"?&enc:&fenc)}
set statusline+=\ \ pos
set statusline+=\ %P\ %l\ x\ %c
set statusline+=\ %=
set statusline+=\ \ col\ %{g:colors_name}
set statusline+=\ \ \ \ |
set statusline+=%<

" Barre de fenêtre {{{2

" set winbar=
" "set winbar+=%#statut#
" set winbar+=\ %.43F
" set winbar+=%(\ %m%)
" set winbar+=%(\ %r%)
" set winbar+=\ \ buf\ %n
" set winbar+=\ \ win\ %{winnr()}/%{win_getid()}
" set winbar+=%(%a%)
" set winbar+=\ \ %(%{(&filetype==\"\"?\"\":\"ft\")}\ %Y\ %)
" set winbar+=\ \ enc\ %{(&fenc==\"\"?&enc:&fenc)}
" set winbar+=\ \ pos
" set winbar+=\ %P\ %l\ x\ %c
" set winbar+=\ %=
" set winbar+=\ \ col\ %{g:colors_name}
" set winbar+=\ \ \ \ |
" set winbar+=%<

"  Zone de commande {{{2

" Hauteur

set cmdheight=2

" Conceal {{{2

"set conceallevel=0

"set concealcursor=i

" Voir aussi ~/racine/config/edit/neovim/after/syntax/html/conceal/neovim

" Couleurs dans le terminal {{{2

if has("termguicolors")
	set termguicolors
endif

" syntax {{{1

"  Activation {{{2

syntax enable

"  Options {{{2

"syntax sync fromstart

syntax sync minlines=7
syntax sync maxlines=84

" :ex commandline {{{1

" ex mode
nnoremap <d-q> Q

" Hauteur de la fenêtre d'historique
set cmdwinheight=15

" Édition de la ligne de commande avec l’historique dans un tampon
" Défaut = <C-F>

"set cedit=<Esc>
"set cedit=<Ins>

" Prévisualisation du résultat {{{2

set inccommand=split

" Commandes {{{2

" Convenient command to see the difference between the current buffer and the
" file it was loaded from, thus the changes you made.
" Only define it when not defined already.

if !exists(":DiffOrig")
  command DiffOrig vert new | set bt=nofile | r ++edit # | 0d_ | diffthis
		  \ | wincmd p | diffthis
endif

" shell {{{2

nnoremap <leader>$h :tabe ~/racine/hist/zsh/$HOST<cr>
nnoremap <leader>$s :tabe ~/racine/snippet/hist/$OPERASYS.zsh<cr>
nnoremap <leader>$S :w! >> ~/racine/snippet/hist/$OPERASYS.zsh<cr>

nnoremap <f10>h :tabe ~/racine/hist/zsh/$HOST<cr>
nnoremap <f10>S :tabe ~/racine/snippet/hist/$OPERASYS.zsh<cr>

" terminal {{{1

" ---- does not work with toggleterm
" ---- guess : zsh tries 'zsh -l' as a single string,
" ---- not as word split 'zsh' '-l'

"set shell=/usr/bin/zsh
"set shellcmdflag='-l'

" filetypes {{{1

filetype on
filetype plugin on
filetype indent on

" themes {{{1

colorscheme golden-night
"colorscheme Atelier_ForestLight
"colorscheme Atelier_HeathDark
"colorscheme Atelier_SeasideLight
"colorscheme zazen

"  {{{ Historique

" Nombre par défaut pour lignes de commande,
" recherches, nombre de lignes d’entrée

set history=10000

