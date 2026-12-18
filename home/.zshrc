### Oh My Zsh Configuration ###################################################

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load.
ZSH_THEME="minimal"

# Gruber Darker accent: yellow λ and clean git branch (errors stay red)
MNML_OK_COLOR=3

# Stop Oh My Zsh from setting terminal title (user@host: path is too long)
DISABLE_AUTO_TITLE="true"

# Which plugins would you like to load?
plugins=(
  git
  kubectl
  zoxide
  fzf
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh

### User Configuration ########################################################

# --- Fix SSH terminal issues (remotes lack the foot terminfo) ---
alias ssh='TERM=xterm-256color ssh'

# --- Fix Path ---
export PATH="$HOME/.local/bin:$PATH"

# --- Disable bracketed paste confirmation ---
zstyle ':bracketed-paste-magic' active-widgets '.self-*'

# --- Infinite History ---
# Set history to 100 million lines (practically infinite)
HISTSIZE=100000000
SAVEHIST=100000000

# Don't save commands that start with a space (good for passwords/secrets)
setopt HIST_IGNORE_SPACE

# --- Terminal title ---
# Oh My Zsh's title is off (see above). Show the directory while idle, with
# only the last two parts when it is deep, and the command while it runs.
# Programs that set their own title (omp, nvim) override it until they exit.
autoload -Uz add-zsh-hook
_title_idle() { print -Pn '\e]2;%(4~|…/%2~|%~)\a' }
_title_cmd() {
  local cmd=${1//[[:cntrl:]]/ }
  (( ${#cmd} > 60 )) && cmd="${cmd[1,59]}…"
  print -rn -- $'\e]2;'"$cmd"$'\a'
}
add-zsh-hook precmd _title_idle
add-zsh-hook preexec _title_cmd

# --- Editor ---
export EDITOR=nvim
export SYSTEMD_EDITOR=vim
export VIRTUAL_ENV_DISABLE_PROMPT=1

# --- Load custom aliases (must be after oh-my-zsh to override) ---
source ~/zsh_aliases.zsh
# Work-only functions (clients, hosts) live outside the public repo.
[ -f ~/.config/zsh/work.zsh ] && source ~/.config/zsh/work.zsh
. "$HOME/.local/share/../bin/env"
export PATH="$HOME/.local/bin:$PATH"

# --- omp a traves de Dalinar (proxy) ---
# ~/bin/omp es un wrapper que fuerza el trafico de omp por Dalinar.
# Debe ir el ultimo para ganar la resolucion de PATH sobre ~/.local/bin/omp
# (el binario real, autoactualizable, que no se toca).
export PATH="$HOME/bin:$PATH"
