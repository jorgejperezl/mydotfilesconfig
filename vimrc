"Paso 1. Crear arbol de directorios.         [mkdir -p ~/.vim ~/.vim/autoload ~/.vim/backup ~/.vim/colors ~/.vim/plugged]
"Paso 2. Descargar el instalador de plugins. [curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim]
"Paso 3. Descargar el esquema de colores.    [cd ~/.vim/colors/] [curl -o molokai.vim https://raw.githubusercontent.com/tomasr/molokai/master/colors/molokai.vim]
"Paso 4. Abrir el archivo .vim.              [vim ~/.vimrc]
"Paso 5. Indicar el archivo de config.       [:source ~/.vimrc]
"Paso 6. Copiar y pegar el codigo de abajo.
"Paso 7. Instalar los plugins.               [:PlugInstall]

set nocompatible
filetype on
filetype plugin on
filetype indent on

syntax on
set number
set cursorline
set shiftwidth=4
set tabstop=4
set expandtab
set nobackup
set scrolloff=10
set nowrap
set incsearch
set ignorecase
set showcmd
set showmode
set showmatch
set hlsearch

set wildmenu
set wildmode=list:longest

colorscheme molokai

"PLUGINS ------------------------
call plug#begin('~/.vim/plugged')
  Plug 'dense-analysis/ale'
  Plug 'preservim/nerdtree'
call plug#end()

let g:rehash256=1

"STATUS LINE -------------------
set statusline=
set statusline+=\ %F\ %M\ %Y\ %R
set statusline+=%=
set statusline+=\ ascii:\ %b\ hex:\ 0x%B\ row:\ %l\ col:\ %c\ percent:\ %p%%
set laststatus=2
