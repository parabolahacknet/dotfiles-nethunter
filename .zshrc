# Configuración regional (Locale UTF-8)
export LANG=es_EC.UTF-8
export LC_ALL=es_EC.UTF-8
export LC_CTYPE=es_EC.UTF-8

# Dotnet
export DOTNET_ROOT=$HOME/.dotnet
export PATH="$PATH:$HOME/.dotnet"
export PATH="$PATH:$HOME/.dotnet/tools"

# Rutas de usuario
export PATH="$HOME/.local/bin:$PATH"

# Historial
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE

# Estrategia de auto sugerencias
ZSH_AUTOSUGGEST_STRATEGY=(match_prev_cmd history)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40

# Completado
autoload -Uz compinit
compinit

# Alias
if [[ -z "$INSIDE_EMACS" ]]; then
    alias ls='lsd'
    alias ll='lsd -la'
    alias la='lsd -a'
    alias lt='lsd --tree'
fi

# En Arch Linux es bat
# En Kali Linux es batcat
if command -v bat &>/dev/null; then
    alias cat='bat --paging=never --style=plain'
elif command -v batcat &>/dev/null; then
    alias cat='batcat --paging=never --style=plain'
fi

# zsh-autosuggestions
# Ruta en Arch Linux
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
        source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
# Ruta en Kali Linux
elif [[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Starship
# Iniciar Starship solo si no estamos bajo el shell interno de Emacs
if [[ "$TERM" != "dumb" && -z "$INSIDE_EMACS" ]]; then
    eval "$(starship init zsh)"
fi

# Editor de texto por defecto
export EDITOR="emacs -nw"
export SUDO_EDITOR="emacs -nw"

# Cargo
export PATH="$HOME/.cargo/bin:$PATH"

# Función envoltorio para Emacs en terminal
emacs() {
    command emacs -nw "$@"
}

# syntax-highlighting siempre al final
# Ruta en Arch Linux
if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# Ruta en Kali Linux
elif [[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
        source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
