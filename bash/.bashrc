#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
    exec start-hyprland
fi

# Load .env file if it exists
if [ -f "$HOME/.env" ]; then
  set -a       # auto-export everything that follows
  source "$HOME/.env"
  set +a       # stop auto-exporting
fi   

export PATH="/opt/gnatstudio/bin:$HOME/.local/bin:$PATH"

alias ls='ls --color=auto'
alias grep='grep --color=auto'
run() { local f=$1; shift; ./"$f" "$@"; }
map() {
    ln -sfn -- "$1" Labs_CirclePillars_P.upk && echo "Labs_CirclePillars_P.upk -> $1"
}
alias cdmap="cd ~/Games/Heroic/rocketleague/TAGame/CookedPCConsole/"
complete -f run

alias server="ssh -X raspis@raspberrypi.local"

# ── Prompt ──────────────────────────────────────────────
source /usr/share/git/completion/git-prompt.sh
__prompt() {
    local status=$?
    local reset='\[\e[0m\]' dim='\[\e[90m\]' blue='\[\e[1;34m\]'
    local cyan='\[\e[36m\]' magenta='\[\e[35m\]' green='\[\e[32m\]' red='\[\e[31m\]'

    local arrow="${green}❯"
    [[ $status -ne 0 ]] && arrow="${red}❯"

    local git=$(__git_ps1 " ${magenta}%s")

    PS1="\n${cyan}\u${dim}@${cyan}\h ${dim}in ${blue}\w${git}${reset}\n${arrow}${reset} "
}
PROMPT_COMMAND=__prompt

alias nvimc='cd ~/.config/nvim'
alias hypc='cd ~/.config/hypr'
alias src='source ~/.bashrc && echo "sourced .bashrc"'

# ── fzf (** completion, Ctrl-T, Ctrl-R, Alt-C) ─────────
eval "$(fzf --bash)"

export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim
