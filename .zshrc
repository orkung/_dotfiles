FUNCNEST=1000

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ -t 0 && -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export REPO_ROOT=~/assets/workspace-scaffold

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
if [[ "$ZSH_PROMPT_MODE" == minimal ]]; then
  ZSH_THEME=""
else
  ZSH_THEME="powerlevel10k/powerlevel10k"
fi
#ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# Caution: this setting can cause issues with multiline prompts (zsh 5.7.1 and newer seem to work)
# See https://github.com/ohmyzsh/ohmyzsh/issues/5765
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git aws docker autojump fzf-zsh-plugin zsh-completions zsh-history-substring-search zsh-256color zsh-syntax-highlighting)
#plugins=(git fzf-zsh-plugin nvm autojump zsh-autosuggestions zsh-syntax-highlighting zsh-completions zsh-history-substring-search zsh-256color)

source "$ZSH/oh-my-zsh.sh"

typeset -g POWERLEVEL9K_INSTANT_PROMPT=off

# nvm (lazy): default node on PATH now; nvm.sh is sourced only on first
# `nvm` call or when entering a directory tree containing .nvmrc.
export NVM_DIR="$HOME/.config/nvm"
_nvm_bin=("$NVM_DIR"/versions/node/v${$(<"$NVM_DIR/alias/default" 2>/dev/null)#v}*/bin(N[-1]))
(( $#_nvm_bin )) || _nvm_bin=("$NVM_DIR"/versions/node/v*/bin(Nn[-1]))
(( $#_nvm_bin )) && path=("$_nvm_bin[1]" $path)
unset _nvm_bin

_nvm_load() {
  unset -f nvm _nvm_load
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
}
nvm() { _nvm_load; nvm "$@"; }

load-nvmrc() {
  local dir=$PWD
  while [[ -n $dir && ! -f $dir/.nvmrc ]]; do dir=${dir%/*}; done
  [[ -f $dir/.nvmrc ]] || return 0
  (( $+functions[_nvm_load] )) && _nvm_load
  nvm use --silent "$(<"$dir/.nvmrc")" >/dev/null
}

add-zsh-hook chpwd load-nvmrc
load-nvmrc

HISTFILE="$HOME/.zsh_history"
export DIR_HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/dir_history"
HISTSIZE=100000
SAVEHIST=100000
setopt BANG_HIST              # Treat the '!' character specially during expansion.
setopt APPEND_HISTORY         # Append to history rather than replacing it.
setopt EXTENDED_HISTORY       # Write the history file in the ":start:elapsed;command" format.
setopt INC_APPEND_HISTORY     # Write to the history file immediately, not when the shell exits.
setopt SHARE_HISTORY          # Share history between all sessions.
setopt HIST_EXPIRE_DUPS_FIRST # Expire duplicate entries first when trimming history.
setopt HIST_IGNORE_DUPS       # Don't record an entry that was just recorded again.
setopt HIST_IGNORE_ALL_DUPS   # Delete old recorded entry if new entry is a duplicate.
setopt HIST_FIND_NO_DUPS      # Do not display a line previously found.
setopt HIST_IGNORE_SPACE      # Don't record an entry starting with a space.
setopt HIST_SAVE_NO_DUPS      # Don't write duplicate entries in the history file.
setopt HIST_REDUCE_BLANKS     # Remove superfluous blanks before recording entry.
setopt HIST_VERIFY            # Don't execute immediately upon history expansion.
setopt HIST_FCNTL_LOCK        # Safer history writes with concurrent shells.
unsetopt HIST_BEEP            # Avoid audible bell on missing history entries.
autoload -Uz add-zsh-hook
[ -d "${DIR_HISTFILE:h}" ] || mkdir -p "${DIR_HISTFILE:h}"

__dir_history_log() {
    emulate -L zsh

    local command_text="$1"
    command_text="${command_text%$'\n'}"

    [[ -z "${command_text//[[:space:]]/}" ]] && return 0
    [[ "$command_text" == ' '* ]] && return 0

    command_text="${command_text//$'\n'/ ↩ }"
    command_text="${command_text//$'\t'/    }"

    print -r -- "${EPOCHSECONDS}"$'\t'"${PWD}"$'\t'"${command_text}" >>| "$DIR_HISTFILE"
}

add-zsh-hook zshaddhistory __dir_history_log
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"
# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi
# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'
if [[ -t 0 ]]; then
  bindkey -v
fi
export KEYTIMEOUT=1
# bindkey '^d' exit

export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export INTELLI_HOME="$HOME/.local/share/intelli-shell"
typeset -U path PATH
path=(
  "$HOME/.local/bin"
  "$HOME/.rvm/gems/ruby-2.5.0@task-web/bin"
  /usr/local/bin
  "$HOME/bin"
  "$HOME/.rvm/gems/ruby-2.7.1/bin"
  "$HOME/.rvm/bin"
  "$HOME/.pyenv/bin"
  "$HOME/.pyenv/versions/3.9.0/bin"
  "$HOME/.pyenv/versions/2.7.18/bin"
  "$HOME/.cargo/bin"
  "$HOME/Downloads/crc-linux-1.25.0-amd64"
  "${KREW_ROOT:-$HOME/.krew}/bin"
  "$HOME/go/bin"
  "$JAVA_HOME/bin"
  "$INTELLI_HOME/bin"
  "$HOME/.vscode-server/extensions/openai.chatgpt-0.4.79-linux-x64/bin/linux-x86_64"
  $path
)
export PATH

[[ -r "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"
alias dotfiles="/usr/bin/git --git-dir=${HOME}/.dotfiles --work-tree=${HOME}"
[[ -r "$HOME/.zsh.secrets" ]] && source "$HOME/.zsh.secrets"

[[ -r /usr/share/autojump/autojump.sh ]] && source /usr/share/autojump/autojump.sh
#alias tmux="TERM=xterm-256color /usr/bin/tmux"
#alias tmux="TERM=screen-256color-bce tmux"
#alias tmux="TERM=tmux-256color tmux"
#alias tmux='tmux new "export TERM=screen-256color-bce; $SHELL"'
#export TERM="xterm-256color"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias ......="cd ../../../../.."

# from vejetaryenvampir https://notabug.org/vejetaryenvampir/dots/src/master/.config/shortcuts/aliases
tur() { curl -s "https://tureng.com/en/turkish-english/$(echo "$@" | tr [A-Z] [a-z])" | elinks -dump | sed '1,60d;/Pronunciation in context/q' | less; }
tdk() { curl -s "http://www.tdk.gov.tr/index.php?option=com_gts&view=gts&kelime=$*" | elinks -dump | sed '1,65d;/kez söz arandı./q' | less; }
alias cla='claude agents --cwd "$PWD"'
alias toast='powershell.exe -command New-BurntToastNotification'
alias tp='trans -p'
#eval "$(register-python-argcomplete pipx)"
export HOST_IP="$(ip route | awk '/^default/{print $3}')"
export PULSE_SERVER="tcp:$HOST_IP"
#export DISPLAY="$HOST_IP:0.0"
#alias gacp="git add -A && git commit -m "." && git push"
alias g="git"
alias gp="git push"
alias gl="git log --oneline --graph --decorate --all"
alias gco="git checkout"
alias gcb="git checkout -b"
alias gpl="git pull"
alias gd="git diff"
alias gds="git diff --staged"
alias glg="git log --stat"
alias glgp="git log --pretty=format:'%h - %an, %ar : %s'"
alias gs="git status"
alias dad="dotfiles add"
alias dco="dotfiles commit"
alias dpu="dotfiles push"
export FZF_BASE="${FZF_BASE:-/usr/bin/fzf}"
#eval $(crc oc-env)
alias bat='upower -i /org/freedesktop/UPower/devices/battery_BAT0 |grep -E "state|to\ full|percentage"'
alias gp="git push"
alias gc="git commit -m"
# ga() {
#     if [[ $# -eq 0 ]]; then
#         echo "Usage: ga <file> [file...]"
#         return 1
#     fi
#
#     git add "$@"
# }
#POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(context dir vcs newline)
#POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(load)

#eval "$(atuin init zsh)"
#source ~/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
if [[ "$ZSH_PROMPT_MODE" == minimal ]]; then
  PROMPT='❯'
  RPROMPT=''
else
  [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
fi

alias minimal='ZSH_PROMPT_MODE=minimal exec zsh'
alias default='unset ZSH_PROMPT_MODE; exec zsh'

#function tentr() {
#    trans :tr "$1" | head -n 25
#}
#function ttren() {
#    trans :en "$1" | head -n 25
#}
#
#function tenen() {
#    trans :en "$1" | head -n 25
#}

# Running under WSL (Windows Subsystem for Linux)?
if uname -r | grep -q 'microsoft'; then
    WSL_running=true
else
    WSL_running=false
fi

alias lh="ls -ld .?*"
alias lr="ls -alhtr"
alias random="tr -dc A-Za-z0-9 </dev/urandom | head -c 13; echo"
source $HOME/zsh.include.sh

#source $HOME/.config/broot/launcher/bash/br

# eval "$(gh copilot alias -- zsh)"
alias neo='source $(pwd)/venv/bin/activate && python3 $(pwd)/main.py'
#export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense' # optional
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
zstyle ':omz:plugins:kubectx' async-prompt no
# source <(carapace _carapace)

#socket=$(ls -1t /run/user/$UID/vscode-ipc-*.sock 2> /dev/null head -1)
#export VSCODE_IPC_HOOK_CLI=$(ls -tr /tmp/vscode-ipc-* | tail -n 1)
#export VSCODE_IPC_HOOK_CLI=`ls -tr /mnt/wslg/runtime-dir/vscode-ipc-* | tail -n 1`
#export VSCODE_IPC_HOOK_CLI=$(lsof | grep $UID/vscode-ipc | awk '{print $(NF-1)}' | head -n 1)
#export VSCODE_IPC_HOOK_CLI=${socket}

#eval "$(starship init zsh)"
#export FUNCNEST=100

#export NVM_DIR="$HOME/.nvm"
#[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
#[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

#export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")" [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
setopt NULL_GLOB
# compinit already run by oh-my-zsh; repeating it rebuilds the dump each start.
#compdef k9s
compdef _k9s k9s

# zsh completion for k9s                                  -*- shell-script -*-

__k9s_debug()
{
    local file="$BASH_COMP_DEBUG_FILE"
    if [[ -n ${file} ]]; then
        echo "$*" >> "${file}"
    fi
}

_k9s()
{
    local shellCompDirectiveError=1
    local shellCompDirectiveNoSpace=2
    local shellCompDirectiveNoFileComp=4
    local shellCompDirectiveFilterFileExt=8
    local shellCompDirectiveFilterDirs=16
    local shellCompDirectiveKeepOrder=32

    local lastParam lastChar flagPrefix requestComp out directive comp lastComp noSpace keepOrder
    local -a completions

    __k9s_debug "\n========= starting completion logic =========="
    __k9s_debug "CURRENT: ${CURRENT}, words[*]: ${words[*]}"

    # The user could have moved the cursor backwards on the command-line.
    # We need to trigger completion from the $CURRENT location, so we need
    # to truncate the command-line ($words) up to the $CURRENT location.
    # (We cannot use $CURSOR as its value does not work when a command is an alias.)
    words=("${=words[1,CURRENT]}")
    __k9s_debug "Truncated words[*]: ${words[*]},"

    lastParam=${words[-1]}
    lastChar=${lastParam[-1]}
    __k9s_debug "lastParam: ${lastParam}, lastChar: ${lastChar}"

    # For zsh, when completing a flag with an = (e.g., k9s -n=<TAB>)
    # completions must be prefixed with the flag
    setopt local_options BASH_REMATCH
    if [[ "${lastParam}" =~ '-.*=' ]]; then
        # We are dealing with a flag with an =
        flagPrefix="-P ${BASH_REMATCH}"
    fi

    # Prepare the command to obtain completions
    requestComp="${words[1]} __complete ${words[2,-1]}"
    if [ "${lastChar}" = "" ]; then
        # If the last parameter is complete (there is a space following it)
        # We add an extra empty parameter so we can indicate this to the go completion code.
        __k9s_debug "Adding extra empty parameter"
        requestComp="${requestComp} \"\""
    fi

    __k9s_debug "About to call: eval ${requestComp}"

    # Use eval to handle any environment variables and such
    out=$(eval ${requestComp} 2>/dev/null)
    __k9s_debug "completion output: ${out}"

    # Extract the directive integer following a : from the last line
    local lastLine
    while IFS='\n' read -r line; do
        lastLine=${line}
    done < <(printf "%s\n" "${out[@]}")
    __k9s_debug "last line: ${lastLine}"

    if [ "${lastLine[1]}" = : ]; then
        directive=${lastLine[2,-1]}
        # Remove the directive including the : and the newline
        local suffix
        (( suffix=${#lastLine}+2))
        out=${out[1,-$suffix]}
    else
        # There is no directive specified.  Leave $out as is.
        __k9s_debug "No directive found.  Setting do default"
        directive=0
    fi

    __k9s_debug "directive: ${directive}"
    __k9s_debug "completions: ${out}"
    __k9s_debug "flagPrefix: ${flagPrefix}"

    if [ $((directive & shellCompDirectiveError)) -ne 0 ]; then
        __k9s_debug "Completion received error. Ignoring completions."
        return
    fi

    local activeHelpMarker="_activeHelp_ "
    local endIndex=${#activeHelpMarker}
    local startIndex=$((${#activeHelpMarker}+1))
    local hasActiveHelp=0
    while IFS='\n' read -r comp; do
        # Check if this is an activeHelp statement (i.e., prefixed with $activeHelpMarker)
        if [ "${comp[1,$endIndex]}" = "$activeHelpMarker" ];then
            __k9s_debug "ActiveHelp found: $comp"
            comp="${comp[$startIndex,-1]}"
            if [ -n "$comp" ]; then
                compadd -x "${comp}"
                __k9s_debug "ActiveHelp will need delimiter"
                hasActiveHelp=1
            fi

            continue
        fi

        if [ -n "$comp" ]; then
            # If requested, completions are returned with a description.
            # The description is preceded by a TAB character.
            # For zsh's _describe, we need to use a : instead of a TAB.
            # We first need to escape any : as part of the completion itself.
            comp=${comp//:/\\:}

            local tab="$(printf '\t')"
            comp=${comp//$tab/:}

            __k9s_debug "Adding completion: ${comp}"
            completions+=${comp}
            lastComp=$comp
        fi
    done < <(printf "%s\n" "${out[@]}")

    # Add a delimiter after the activeHelp statements, but only if:
    # - there are completions following the activeHelp statements, or
    # - file completion will be performed (so there will be choices after the activeHelp)
    if [ $hasActiveHelp -eq 1 ]; then
        if [ ${#completions} -ne 0 ] || [ $((directive & shellCompDirectiveNoFileComp)) -eq 0 ]; then
            __k9s_debug "Adding activeHelp delimiter"
            compadd -x "--"
            hasActiveHelp=0
        fi
    fi

    if [ $((directive & shellCompDirectiveNoSpace)) -ne 0 ]; then
        __k9s_debug "Activating nospace."
        noSpace="-S ''"
    fi

    if [ $((directive & shellCompDirectiveKeepOrder)) -ne 0 ]; then
        __k9s_debug "Activating keep order."
        keepOrder="-V"
    fi

    if [ $((directive & shellCompDirectiveFilterFileExt)) -ne 0 ]; then
        # File extension filtering
        local filteringCmd
        filteringCmd='_files'
        for filter in ${completions[@]}; do
            if [ ${filter[1]} != '*' ]; then
                # zsh requires a glob pattern to do file filtering
                filter="\*.$filter"
            fi
            filteringCmd+=" -g $filter"
        done
        filteringCmd+=" ${flagPrefix}"

        __k9s_debug "File filtering command: $filteringCmd"
        _arguments '*:filename:'"$filteringCmd"
    elif [ $((directive & shellCompDirectiveFilterDirs)) -ne 0 ]; then
        # File completion for directories only
        local subdir
        subdir="${completions[1]}"
        if [ -n "$subdir" ]; then
            __k9s_debug "Listing directories in $subdir"
            pushd "${subdir}" >/dev/null 2>&1
        else
            __k9s_debug "Listing directories in ."
        fi

        local result
        _arguments '*:dirname:_files -/'" ${flagPrefix}"
        result=$?
        if [ -n "$subdir" ]; then
            popd >/dev/null 2>&1
        fi
        return $result
    else
        __k9s_debug "Calling _describe"
        if eval _describe $keepOrder "completions" completions $flagPrefix $noSpace; then
            __k9s_debug "_describe found some completions"

            # Return the success of having called _describe
            return 0
        else
            __k9s_debug "_describe did not find completions."
            __k9s_debug "Checking if we should do file completion."
            if [ $((directive & shellCompDirectiveNoFileComp)) -ne 0 ]; then
                __k9s_debug "deactivating file completion"

                # We must return an error code here to let zsh know that there were no
                # completions found by _describe; this is what will trigger other
                # matching algorithms to attempt to find completions.
                # For example zsh can match letters in the middle of words.
                return 1
            else
                # Perform file completion
                __k9s_debug "Activating file completion"

                # We must return the result of this command, so it must be the
                # last command, or else we must store its result to return it.
                _arguments '*:filename:_files'" ${flagPrefix}"
            fi
        fi
    fi
}

POWERLEVEL9K_MODE='ascii'
# don't run the completion function when being source-ed or eval-ed
if [ "$funcstack[1]" = "_k9s" ]; then
    _k9s
fi

#tmux-git-autofetch() {(/root/.tmux/plugins/tmux-git-autofetch/git-autofetch.tmux --current &)}
#add-zsh-hook chpwd tmux-git-autofetch

# VS Code wrapper to pass all arguments correctly
#code() {
#  local bin="$(ls -1dt $HOME/.vscode-server/cli/servers/*/server/bin/remote-cli/code $HOME/.vscode-server/bin/*/bin/remote-cli/code 2>/dev/null | head -n 1)"
#  if [[ $# -eq 0 ]]; then
#    "$bin" .
#  else
#    "$bin" "$@"
#  fi
#}

# code() {
#   local win_code="/mnt/c/Users/cavit.g/AppData/Local/Programs/Microsoft VS Code/bin/code"
#
#   unset VSCODE_IPC_HOOK_CLI
#   [[ -n "$TMUX" ]] && tmux setenv -gu VSCODE_IPC_HOOK_CLI 2>/dev/null
#
#   [[ $# -eq 0 ]] && "$win_code" . || "$win_code" "$@"
# }

# Windows home as a WSL path, cached because cmd.exe adds ~180ms per shell
_winhome_cache=~/.cache/winhome
if [[ ! -s $_winhome_cache ]]; then
  mkdir -p ${_winhome_cache:h}
  wslpath "$(cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r')" > $_winhome_cache
fi
export WINHOME=$(<$_winhome_cache)
unset _winhome_cache

code() {
  local win_code="$WINHOME/AppData/Local/Programs/Microsoft VS Code/bin/code"
  if (( $# == 0 )); then
      "$win_code" .
    else
      "$win_code" "$@"
    fi
  }


#code () {
#  local bin="$(ls -1dt $HOME/.vscode-server/cli/servers/*/server/bin/remote-cli/code $HOME/.vscode-server/bin/*/bin/remote-cli/code 2>/dev/null | head -n 1)"
#
#  if [[ -z "$bin" ]]; then
#    print -u2 "VS Code remote CLI not found"
#    return 1
#  fi
#
#  [[ $# -eq 0 ]] && "$bin" . || "$bin" "$@"
#}

#code () {
#  _fix_stale_vscode_ipc
#
#  if [[ -n "$VSCODE_IPC_HOOK_CLI" && -S "$VSCODE_IPC_HOOK_CLI" ]]; then
#    local bin="$(ls -1dt $HOME/.vscode-server/cli/servers/*/server/bin/remote-cli/code $HOME/.vscode-server/bin/*/bin/remote-cli/code 2>/dev/null | head -n 1)"
#    [[ $# -eq 0 ]] && "$bin" . || "$bin" "$@"
#  else
#    local win_code="/mnt/c/Users/cavit.g/AppData/Local/Programs/Microsoft VS Code/bin/code"
#    [[ $# -eq 0 ]] && "$win_code" . || "$win_code" "$@"
#  fi
#}

#_fix_stale_vscode_ipc
#code () {
#  if [[ -n "$VSCODE_IPC_HOOK_CLI" ]]; then
#    local bin="$(ls -1dt $HOME/.vscode-server/cli/servers/*/server/bin/remote-cli/code $HOME/.vscode-server/bin/*/bin/remote-cli/code 2>/dev/null | head -n 1)"
#    [[ $# -eq 0 ]] && "$bin" . || "$bin" "$@"
#  else
#    [[ $# -eq 0 ]] && command /mnt/c/Users/cavit.g/AppData/Local/Programs/Microsoft\ VS\ Code/bin/code . || command /mnt/c/Users/cavit.g/AppData/Local/Programs/Microsoft\ VS\ Code/bin/code "$@"
#  fi
#}

## Fix VS Code IPC socket for tmux sessions
#if [ -d "/tmp" ]; then
#  export VSCODE_IPC_HOOK_CLI=$(ls -tr /tmp/vscode-ipc-* 2>/dev/null | tail -n 1)
#typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
#fi
## Fix VS Code IPC socket for tmux sessions
#if [ -d "/mnt/wslg/runtime-dir" ]; then
#  export VSCODE_IPC_HOOK_CLI=$(ls -tr /mnt/wslg/runtime-dir/vscode-ipc-* 2>/dev/null | tail -n 1)
#fi

# Prompt enhancer using Claude API
enhance() {
    local question="$*"
    echo "Enhancing: $question"
    echo ""

    # Call Claude API (requires anthropic-cli or similar)
    # Or just remind yourself to ask properly:
    echo "Consider adding:"
    echo "- Environment/tech stack"
    echo "- Current state vs goal"
    echo "- Constraints (time/budget/skills)"
    echo "- Expected output format"
    echo ""
    echo "Enhanced template:"
    echo "\"I need to $question"
    echo ""
    echo "Environment: [YOUR_STACK]"
    echo "Requirements: [WHAT_YOU_NEED]"
    echo "Constraints: [LIMITATIONS]"
    echo "Please provide: [EXPECTED_OUTPUT]\""
}

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
alias bat=batcat


# Start SSH agent automatically
if [[ -t 0 && -z "$SSH_AUTH_SOCK" ]]; then
  eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519_wacavitg
ssh-add ~/.ssh/wg_ansible_ed25519
#ssh-add ~/.ssh/id_ed25519_orkung
# ssh-add ~/.ssh/kafein-ssh
# ssh-add ~/.ssh/id_ed25519

fi
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
#. "/root/.deno/env"

# Auto-update VS Code IPC socket for tmux compatibility
# This ensures Antigravity works in tmux by only picking sockets with active listeners
if [ -d "/mnt/wslg/runtime-dir" ]; then
  # Find the newest socket that actually has a listener
  active_socket=$(ss -xl 2>/dev/null | grep -o '/mnt/wslg/runtime-dir/vscode-ipc-.*\.sock' | tail -n 1)
  if [ -n "$active_socket" ]; then
    export VSCODE_IPC_HOOK_CLI="$active_socket"
  fi
fi

# Add to ~/.zshrc
autoload -U +X bashcompinit && bashcompinit
complete -C '/usr/local/bin/aws_completer' aws
complete -o nospace -C /usr/bin/terraform terraform
fpath=($fpath ~/.zsh/completion)
# zsh (~/.zshrc, after compinit)
eval "$(ccmux completion zsh)"

# Add to ~/.zshrc
alias awsp='export AWS_PROFILE=$(aws configure list-profiles | fzf)'
alias awsr='export AWS_REGION=$(aws ec2 describe-regions --query "Regions[].RegionName" --output text | tr "\t" "\n" | fzf)'
alias awswho='aws sts get-caller-identity'

# Add to ~/.zshrc
awsprofile() {
  if [ -z "$1" ]; then
    echo "Current profile: ${AWS_PROFILE:-default}"
    echo "Available profiles:"
    aws configure list-profiles
  else
    export AWS_PROFILE=$1
    echo "Switched to profile: $1"
  fi
}
alias awslogin='aws sso login --profile ${AWS_PROFILE:-default}'

awsmfa() {
  aws sts get-session-token --serial-number $1 --token-code $2
}

# --- Zsh Integration (using ZLE - Zsh Line Editor) ---
# https://zsh.sourceforge.io/Guide/zshguide04.html
# https://zsh.sourceforge.io/Doc/Release/Zsh-Line-Editor.html

# IntelliShell
export INTELLI_SEARCH_HOTKEY='^G'        # Ctrl-G
export INTELLI_VARIABLE_HOTKEY='^X'      # Ctrl-X
export INTELLI_BOOKMARK_HOTKEY='^Y'      # Ctrl-Y
export INTELLI_FIX_HOTKEY='^F'           # Ctrl-F
export INTELLI_SKIP_ESC_BIND=1

alias is="intelli-shell"
eval "$(intelli-shell init zsh)"
# source ~/.local/share/intelli-shell/bin/intelli-shell

# Override the generated widgets with vi-mode aware bindings and a friendlier
# bookmark flow: save the current command, or fall back to the last history item.
function _intelli_exec {
  local temp_result_file
  temp_result_file=$(mktemp)

  BUFFER=""
  zle -I

  intelli-shell --skip-execution --file-output "$temp_result_file" "$@"
  local exit_status=$?

  if [[ ! -s "$temp_result_file" ]]; then
    rm -f "$temp_result_file" 2>/dev/null
    return $exit_status
  fi

  local -a lines
  lines=("${(f)$(<"$temp_result_file")}")
  rm -f "$temp_result_file" 2>/dev/null

  local out_status="${lines[1]}"
  local action=""
  local command=""

  if ((${#lines[@]} > 1)); then
    action="${lines[2]}"
  fi
  if ((${#lines[@]} > 2)); then
    command="${(F)lines[3,-1]}"
  fi

  if [[ "$out_status" != "DIRTY" && $exit_status -eq 0 ]]; then
    zle .redisplay
  fi

  if [[ "$action" == "REPLACE" ]]; then
    BUFFER="$command"
    zle .end-of-line
  elif [[ "$action" == "EXECUTE" ]]; then
    BUFFER="$command"
    zle .accept-line
  fi
}

function _intelli_search {
  _intelli_exec search -i "$BUFFER"
}

function _intelli_save {
  local command_to_save="$BUFFER"

  if [[ -z "${command_to_save//[[:space:]]/}" ]]; then
    command_to_save="$(fc -ln -1)"
    command_to_save="${command_to_save#"${command_to_save%%[![:space:]]*}"}"
  fi

  _intelli_exec new -i "$command_to_save"
}

function _intelli_variable {
  _intelli_exec replace -i "$BUFFER"
}

function _intelli_fix {
  local hist
  hist=$(fc -l -n -5)
  _intelli_exec fix --history "$hist" "$BUFFER"
}

zle -N _intelli_search
zle -N _intelli_save
zle -N _intelli_variable
zle -N _intelli_fix

bindkey -M viins '^G' _intelli_search
bindkey -M vicmd '^G' _intelli_search
bindkey -M viins '^Y' _intelli_save
bindkey -M vicmd '^Y' _intelli_save
bindkey -M viins '^X' _intelli_variable
bindkey -M vicmd '^X' _intelli_variable
bindkey -M viins '^F' _intelli_fix
bindkey -M vicmd '^F' _intelli_fix

# VS Code shell integration
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
  typeset _integration_path
  _integration_path=$(code --locate-shell-integration-path zsh 2>/dev/null)
  if [[ -n "$_integration_path" && -f "$_integration_path" ]]; then
    source "$_integration_path"
  fi
fi

__apply_interactive_keybindings() {
  bindkey -v

  if zle -la | grep -qx 'history-substring-search-up'; then
    bindkey '^[[A' history-substring-search-up
    bindkey '^[[B' history-substring-search-down
    bindkey -M viins '^[[A' history-substring-search-up
    bindkey -M viins '^[[B' history-substring-search-down
    bindkey -M vicmd 'k' history-substring-search-up
    bindkey -M vicmd 'j' history-substring-search-down
    bindkey -M viins '^P' history-substring-search-up
    bindkey -M viins '^N' history-substring-search-down
  fi

  zle -N _intelli_search
  zle -N _intelli_save
  zle -N _intelli_variable
  zle -N _intelli_fix
  bindkey -M viins '^G' _intelli_search
  bindkey -M vicmd '^G' _intelli_search
  bindkey -M viins '^Y' _intelli_save
  bindkey -M vicmd '^Y' _intelli_save
  bindkey -M viins '^X' _intelli_variable
  bindkey -M vicmd '^X' _intelli_variable
  bindkey -M viins '^F' _intelli_fix
  bindkey -M vicmd '^F' _intelli_fix

  # Restore CTRL-R keybinding for fzf history search
  bindkey -M viins '^R' fzf-history-widget
  bindkey -M vicmd '^R' fzf-history-widget

  # Ctrl+V pastes the Windows clipboard, so Win+V works (it sends Ctrl+V)
  bindkey -M viins '^V' _paste_windows_clipboard
  bindkey -M vicmd '^V' _paste_windows_clipboard
}

# Insert the Windows clipboard at the cursor; never runs the command,
# even if the text ends with a newline.
_paste_windows_clipboard() {
  LBUFFER+=$(powershell.exe -NoProfile -Command \
    '[Console]::OutputEncoding=[Text.Encoding]::UTF8; Get-Clipboard -Raw' \
    2>/dev/null | tr -d '\r')
}
zle -N _paste_windows_clipboard

if [[ -o interactive ]]; then
  __apply_interactive_keybindings
fi


# Apply unified diff patches from stdin (or from a patch-string argument).
apply_patch() {
  if ! command -v git >/dev/null 2>&1; then
    echo "apply_patch: git is required" >&2
    return 127
  fi

  if [[ $# -gt 0 ]]; then
    printf '%s\n' "$*" | git apply --recount --whitespace=nowarn -
  else
    git apply --recount --whitespace=nowarn -
  fi
}

# ---------------------------- commented out ---------------------------- #
# Select pod
#kp() {
#    kubectl get pods --no-headers | awk '{print $1}' | fzf
#}
#
## Logs from selected pod
#kl() {
#    kubectl logs -f "$(kp)"
#}
## Exec into selected pod
#ke() {
#    kubectl exec -it "$(kp)" -- sh
#}

# kubectl completion
#source <(kubectl completion bash)
#complete -o default -F __start_kubectl k
_kubectl_completion_cache="$HOME/.zsh_kubectl_completion"
_kubectl_version_cache="$HOME/.zsh_kubectl_completion.version"

# Regenerate only when the kubectl binary is newer than the cache (a file
# mtime test, no process spawned at shell start).
if [[ ! -s "$_kubectl_completion_cache" || ${commands[kubectl]:A} -nt "$_kubectl_completion_cache" ]]; then
  kubectl completion zsh > "$_kubectl_completion_cache" 2>/dev/null
fi
unset _kubectl_version_cache
source "$_kubectl_completion_cache"
alias k=kubectl
compdef __start_kubectl k

## aliases
#alias k='kubectl'
#alias kctx='kubectx'
#alias kns='kubens'．
#
## optional: show current context/namespace
#kube_prompt() {
#  local ctx ns
#  ctx=$(kubectl config current-context 2>/dev/null)
#  ns=$(kubectl config view --minify --output 'jsonpath={..namespace}' 2>/dev/null)
#  [ -z "$ns" ] && ns=default
#  [ -n "$ctx" ] && echo "[$ctx:$ns] "
#}

#export BROWSER=wslview
# # Define key bindings, using defaults if environment variables are not set
# intelli_search_key="${INTELLI_SEARCH_HOTKEY:-^@}"
# intelli_bookmark_key="${INTELLI_BOOKMARK_HOTKEY:-^b}"
# intelli_variable_key="${INTELLI_VARIABLE_HOTKEY:-^l}"
# intelli_fix_key="${INTELLI_FIX_HOTKEY:-^x}"
#
# # Helper function to execute intelli-shell and update the ZLE buffer
# function _intelli_exec {
#   local temp_result_file=$(mktemp)
#
#   # Clear the buffer and invalidate to force a redraw of the line
#   BUFFER=""
#   zle -I
#
#   # Run intelli-shell
#   intelli-shell --skip-execution --file-output "$temp_result_file" "$@"
#   local exit_status=$?
#
#   # If the output file is missing or empty, there's nothing to process (likely a crash)
#   if [[ ! -s "$temp_result_file" ]]; then
#     rm -f "$temp_result_file" 2>/dev/null
#     return $exit_status
#   fi
#
#   # Read the file content and parse it
#   local -a lines
#   lines=("${(f)$(<"$temp_result_file")}")
#   rm -f "$temp_result_file" 2>/dev/null
#   local out_status="${lines[1]}"
#   local action=""
#   local command=""
#   if ((${#lines[@]} > 1)); then
#     action="${lines[2]}"
#   fi
#   if ((${#lines[@]} > 2)); then
#     command="${(F)lines[3,-1]}"
#   fi
#
#   # Determine whether to start a new prompt line
#   if [[ "$out_status" == "DIRTY" || $exit_status -ne 0 ]]; then
#     # Nothing to do, ZLE will redraw the prompt on the next line (because of `zle -I` above)
#   else
#     # For any clean action, stay on the same line.
#     zle .redisplay
#   fi
#
#   # Determine the content of the buffer
#   if [[ "$action" == "REPLACE" ]]; then
#     BUFFER="$command"
#     zle .end-of-line
#   elif [[ "$action" == "EXECUTE" ]]; then
#     BUFFER="$command"
#     zle .accept-line
#   fi
# }
#
# # ZLE widget function for searching
# function _intelli_search {
#   _intelli_exec search -i "$BUFFER"
# }
#
# # ZLE widget function for saving/bookmarking
# function _intelli_save {
#   _intelli_exec new -i "$BUFFER"
# }
#
# # ZLE widget function for variable replacement
# function _intelli_variable {
#   _intelli_exec replace -i "$BUFFER"
# }
#
# # ZLE widget function for fixing commands
# function _intelli_fix {
#   local hist
#   hist=$(fc -l -n -5)
#   _intelli_exec fix --history "$hist" "$BUFFER"
# }
#
# # Bind ESC to kill the whole line if not skipped (only in insert mode for vi users)
# if [[ "${INTELLI_SKIP_ESC_BIND:-0}" == "0" ]]; then
#   # bindkey -M viins '\e' kill-whole-line
# fi
#
# # Register the functions as ZLE widgets
# zle -N _intelli_search
# zle -N _intelli_save
# zle -N _intelli_variable
# zle -N _intelli_fix
#
# # Bind the keys to the widgets in both viins and vicmd keymaps
# bindkey -M viins "$intelli_search_key" _intelli_search
# bindkey -M vicmd "$intelli_search_key" _intelli_search
#
# bindkey -M viins "$intelli_bookmark_key" _intelli_save
# bindkey -M vicmd "$intelli_bookmark_key" _intelli_save
#
# bindkey -M viins "$intelli_variable_key" _intelli_variable
# bindkey -M vicmd "$intelli_variable_key" _intelli_variable
#
# bindkey -M viins "$intelli_fix_key" _intelli_fix
# bindkey -M vicmd "$intelli_fix_key" _intelli_fix
#
# # Export the execution prompt variable
# export INTELLI_EXEC_PROMPT="$(print -r -- "$PS2" | sed 's/%{//g; s/%}//g')"


#bindkey '^[[A' history-substring-search-up
#bindkey '^[[B' history-substring-search-down
#bindkey -M vicmd 'k' history-substring-search-up
#bindkey -M vicmd 'j' history-substring-search-down
#bindkey -M viins '^P' history-substring-search-up
#bindkey -M viins '^N' history-substring-search-down

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
# alias dedockify="docker run -v /var/run/docker.sock:/var/run/docker.sock --rm mrhavens/dedockify"
# alias k="kubectl"
# alias kx="kubectl exec -it"
# alias kgn="kubectl get nodes -o wide"
# alias kgns="kubectl get ns"
alias kcl="kubectl config get-contexts"
alias kcc="kubectl config current-context"
# alias kbgp="kubectl get pods -o wide -n kube-system"
# alias kbgd="kubectl get deploy -o wide -n kube-system"
# alias kbgsvc="kubectl get svc -o wide -n kube-system"
# alias kbgpall="kubectl get pods -o wide --all-namespaces"
# alias kbgdall="kubectl get deploy -o wide --all-namespaces"
# alias kbgsvcall="kubectl get svc -o wide --all-namespaces"
# alias kgnall="kubectl get nodes -o wide"
# #vauld() { kubectl exec -n vault vault-0 -- vault "$@"; }
# klogs() { kubectl logs -f --tail=100 -n "$1" "$2" "${@:3}"; }
# kexec() {
#   local namespace pod
#   namespace="$1"
#   pod="$2"
#   shift 2
#   if (( $# == 0 )); then
#     kubectl exec -it -n "$namespace" "$pod" -- /bin/bash
#   else
#     kubectl exec -it -n "$namespace" "$pod" -- "$@"
#   fi
# }
# kgp() { kubectl get pods -o wide -n "$1"; }
# kgs() { kubectl get svc -o wide -n "$1"; }
# kgd() { kubectl get deploy -o wide -n "$1"; }
# kctx() { kubectl config use-context "$1"; }
# kcu() { kubectl config use-context "$1"; }
# kcd() { builtin cd "$HOME/kubeconfigs" && kubectl config use-context "$1" && builtin cd - >/dev/null; }
# kga() { kubectl get all -o wide -n "$1"; }
# kdel() { kubectl delete -n "$1" "$2" "${@:3}"; }
# kdp() { kubectl describe pod -n "$1" "$2"; }
# kdd() { kubectl describe deploy -n "$1" "$2"; }
# kds() { kubectl describe svc -n "$1" "$2"; }
# kdn() { kubectl describe node "$1"; }
# kdi() { kubectl describe ing -n "$1" "$2"; }
# kcp() { kubectl config set-context --current --namespace="$1"; }
# kpf() { kubectl port-forward -n "$1" "$2" "$3:$4"; }
kclp() { kubectl config get-contexts | grep -- "$1"; }
# kdelp() { kubectl delete pod -n "$1" "$2"; }
# kdr() { kubectl drain "$1" --ignore-daemonsets --delete-local-data; }
# kdu() { kubectl uncordon "$1"; }
# kbdp() { kubectl describe pod -n kube-system "$1"; }
# kbdd() { kubectl describe deploy -n kube-system "$1"; }
# kbdsvc() { kubectl describe svc -n kube-system "$1"; }
# kbi() { kubectl describe ing -n kube-system "$1"; }
# kbdpall() { kubectl describe pod --all-namespaces "$1"; }
# kbddall() { kubectl describe deploy --all-namespaces "$1"; }
# kbdsvcall() { kubectl describe svc --all-namespaces "$1"; }
# kbiall() { kubectl describe ing --all-namespaces "$1"; }
#alias tami="export TASKRC=${HOME}/.task_misc"
#alias tawo="unset TASKRC"
#alias t="/bin/task"
#alias ta='/bin/task add pro:"$1" pri:"$2" "$3"'
#alias tr="task ready"
#alias trpw="tr pro:work"
#alias trpb="tr pro:budget"
#alias trpm="tr pro:misc"
#alias trph="tr pro:home"
#alias trpc="tr pro:comp"
#
#alias tc="task context"
#alias tcd="tc devops"
#alias tcn="tc none"
#
#taskaddlong() {
#    task add +next pro:$1 pri:$2 +$3 due:$4 scheduled:$5 wait:$6 $7
#}
#
#taskaddshort() {
#    task add pro:$1 pri:$2 +$3 due:$4 $5
#}
#alias reload="source ~/.zshrc"
#
#alias tal=taskaddlong
#alias tas=taskaddshort
#
#alias ttcd="~/bin/tt context devops ; sleep 0.1 ; ~/bin/tt"
#alias ttcn="tt context none ; sleep 0.1 ; ~/bin/tt"
#alias ttpn="~/bin/tt ready pro: ; sleep 0.1 ; ~/bin/tt"
#alias ttpb="~/bin/tt ready pro:budget"
#alias ttpc="~/bin/tt ready pro:comp"
#alias ttpm="~/bin/tt ready pro:misc"
#alias ttph="~/bin/tt ready pro:home"
#alias ttpw="~/bin/tt ready pro:work"
#alias ttpwsu="~/bin/tt ready pro:work.support"
#alias ttpwmi="~/bin/tt ready pro:work.misc"
#alias ttpwop="~/bin/tt ready pro:work.ops"
#alias ttpwde="~/bin/tt ready pro:work.dev"
#alias ttpn="~/bin/tt long pro:"
#alias ttpw="~/bin/tt long pro:work ; sleep 0.1 ; ~/bin/tt"
#alias ttc="~/bin/tt context comp ; sleep 0.1 ; ~/bin/tt"
#alias tth="~/bin/tt context home ; sleep 0.1 ; ~/bin/tt"
#alias ttm="~/bin/tt context misc ; sleep 0.1 ; ~/bin/tt"
#alias ttb="~/bin/tt context budget ; sleep 0.1 ; ~/bin/tt"
#taskaddworksupport() {
#    task add pro:work.support pri:$1 +$2 due:$3 scheduled:$4 $5
#}
#taskaddshortworksupport() {
#    task add pro:work.support pri:$1 +$2 due:$3 $4
#}
#alias tawsu=taskaddworksupport
#alias taswsu=taskaddshortworksupport
#
#taskaddworkmisc() {
#    task add pro:work.misc pri:$1 +$2 due:$3 scheduled:$4 $5
#}
#taskaddshortworkmisc() {
#    task add pro:work.misc pri:$1 +$2 due:$3 $4
#}
#alias tawmi=taskaddworkmisc
#alias taswmi=taskaddshortworkmisc
#
#taskaddworkdev() {
#    task add pro:work.dev pri:$1 +$2 due:$3 scheduled:$4 $5
#}
#taskaddshortworkdev() {
#    task add pro:work.dev pri:$1 +$2 due:$3 $4
#}
#alias tawde=taskaddworkdev
#alias taswde=taskaddshortworkdev
#
#taskaddworkops() {
#    task add pro:work.ops pri:$1 +$2 due:$3 scheduled:$4 $5
#}
#taskaddshortworkops() {
#    task add pro:work.ops pri:$1 +$2 due:$3 $4
#}
#alias tawop=taskaddworkops
#alias taswop=taskaddshortworkops
#zl() {
#    ~/bin/zargan.py "$@" 2>/dev/null | head -n 10
#}
#export MANPAGER='bash -c "vim -MRn -c \"set ft=man nomod nolist nospell nonu\" -c \"nm q :qa!<CR>\" -c \"nm <end> G\" -c \"nm <home> gg\"</dev/tty <(col -b)"'
#export TASKRC="~/.task_old/.taskrc"
#taskaddworkrefund() {
#    task add pro:work.refund pri:$1 +$2 due:$3 scheduled:$4 $5
#}
#taskaddshortworkrefund() {
#    task add pro:work.refund pri:$1 +$2 due:$3 $4
#}
#alias tawref=taskaddworkrefund
#alias taswref=taskaddshortworkrefund
#alias oc="/mnt/c/Users/Kafein/.crc/bin/oc/oc.exe"
#et() { sdcv -nu "Babylon English-Turkish" "$@" | sed -e "/^-->.*$/d" -e "s/\r\r/\r/" -e "s/<font.*\">/$(printf "\e[34m")/" -e "s/<\/font>/$(printf "\e[00m")/"; }
#alias te="sdcv -cu Turkish-English"
#function ta_proj() { echo "$2" | vipe | tr '\n' '\0' | xargs -0 -n1 -t task add "project:$1"; }

# If use_tmux=1, add these codes to .bashrc/.zshrc:
#[[ -z "$TMUX" && -n "$USE_TMUX" ]] && {
#       [[ -n "$ATTACH_ONLY" ]] && {
#           tmux a 2>/dev/null || {
#               cd && exec tmux
#        }
#        exit
#    }
#    tmux new-window task-pane && tmux new-window task-web && tmux select-window -t 1 && tmux kill-window 2>/dev/null && exec tmux a
##   tmux new-window -c "$PWD" 2>/dev/null && exec tmux a
##tmux new-session -d ; tmux set -g status off ; tmux split-window ; tmux select-pane -t 0 tmux send-keys "${HOME}/bin/task-pane" "Enter" ; tmux new-window ; tmux select-window -t 1 ; tmux send-keys "${HOME}/.rvm/gems/ruby-2.5.0@task-web/bin/task-web" "Enter" ; tmux kill-window
#    exec tmux
#}
#!/bin/bash



alias pbcopy='wclip'

# Paste from Windows clipboard (and strip Windows carriage returns)
alias pbpaste='powershell.exe -Command "Get-Clipboard" | sed "s/\r$//"'

# . "$HOME/.atuin/bin/env"
#export DISPLAY=localhost:0
export LIBGL_ALWAYS_SOFTWARE=1
export WEBKIT_DISABLE_COMPOSITING_MODE=1
export WEBKIT_DISABLE_DMABUF_RENDERER=1
#eval "$(atuin init zsh)"
# nvm is lazy-loaded near the top of this file (after oh-my-zsh).

# DeepL and Translate Shell Turkish translation helper
tentr() {
  {
    printf "=== DeepL ===\n"
    deepl translate "$1" --to tr
    printf "\n=== Translate Shell ===\n"
    trans :tr "$1"
  } | less
}
deepltr() {
  tentr "$1"
}

# DeepL and Translate Shell English translation helper
ttren() {
  {
    printf "=== DeepL ===\n"
    deepl translate "$1" --from tr --to en
    printf "\n=== Translate Shell ===\n"
    trans :en "$1"
  } | less
}
deeplen() {
  ttren "$1"
}

tenen() {
  trans :en "$1" | less
}

#export AWS_ACCESS_KEY_ID="your-aws-access-key-id"
#export AWS_SECRET_ACCESS_KEY="your-aws-secret-access-key"
# If using temporary credentials, also run:
#export AWS_SESSION_TOKEN="your-aws-session-token"
unset GIT_ASKPASS
unset SSH_ASKPASS
unset VSCODE_GIT_ASKPASS_MAIN
unset VSCODE_GIT_ASKPASS_NODE
unset VSCODE_GIT_IPC_HANDLE
export GIT_TERMINAL_PROMPT=1
alias vim='nvim'

#. "$HOME/.local/share/../bin/env"
alias tfcheck='terraform fmt -recursive && terraform validate && terraform plan -lock-timeout=5m -out=tfplan'
ta() {
   tmux set-environment -g WSL_INTEROP "$WSL_INTEROP"
   tmux attach-session "$@"
}

# >>> Codex installer >>>
export PATH="/home/wacavitg/.local/bin:$PATH"
# Added by Antigravity CLI installer


# <<< Codex installer <<<

export PAGER=ov
export GIT_PAGER=ov
export SYSTEMD_PAGER=ov
export MANPAGER=ov

typeset -U path PATH
path=("${(@)path:#/mnt/c/WINDOWS/system32/config/systemprofile/AppData/Local/Microsoft/WindowsApps}")
export PATH
. $(pack completion --shell zsh)

# onsmaster

alias app1='ssh orkun@10.10.99.18 -p 6353'
alias app2='ssh orkun@10.10.99.28 -p 6353'
#alias chat='ssh orkun@10.10.99.23 -p 6353'
alias elk='ssh orkun@10.10.99.15 -p 6353'
alias gitserver='ssh orkun@10.10.99.12 -p 6353'
alias grafana='ssh orkun@10.10.99.19 -p 6353'
alias jira='ssh orkun@10.10.99.16 -p 6353'
alias k8s-master='ssh orkun@10.10.99.32 -p 6353'
alias k8s-worker1='ssh orkun@10.10.99.33 -p 6353'
alias k8s-worker2='ssh orkun@10.10.99.34 -p 6353'
alias k8s-worker3='ssh orkun@10.10.99.35 -p 6353'
alias kafka-prod='ssh orkun@10.10.99.36 -p 6353'
alias kyc-prod='ssh orkun@10.10.99.30 -p 6353'
alias nextcloud='ssh orkun@10.10.99.40 -p 6353'
alias postgresql-prod='ssh orkun@10.10.99.37 -p 6353'
alias prod-dns='ssh orkun@10.10.99.24 -p 6353'
alias prod-mkk='ssh orkun@10.10.99.29 -p 6353'
alias prod-rabbitmq='ssh orkun@10.10.99.26 -p 6353'
alias prod-redis='ssh orkun@10.10.99.25 -p 6353'
alias prod-tde='ssh orkun@10.10.99.41 -p 6353'
alias prod-turn='ssh orkun@10.10.99.22 -p 6353'
alias prometheus='ssh orkun@10.10.99.20 -p 6353'
alias quest-prod='ssh orkun@10.10.99.38 -p 6353'
alias runner='ssh orkun@10.10.99.17 -p 6353'
alias s3='ssh orkun@10.10.99.14 -p 6353'
alias sonar='ssh orkun@10.10.99.21 -p 6353'
alias tradingview='ssh orkun@10.10.99.39 -p 6353'
#alias vault='ssh orkun@10.10.99.13 -p 6353'
alias wazuh-dlp='ssh orkun@10.10.99.31 -p 6353'
alias kafka-pp='ssh orkun@192.168.202.23 -p 6353'
alias postgres-tde='ssh orkun@192.168.202.24 -p 6353'
alias pp-app1='ssh orkun@192.168.202.17 -p 6353'
alias pp-db='ssh orkun@192.168.202.19 -p 6353'
alias pp-dns='ssh orkun@192.168.202.11 -p 6353'
alias pp-kb-app01='ssh orkun@192.168.202.151 -p 6353'
alias pp-kb-db01='ssh orkun@192.168.202.153 -p 6353'
alias pp-kb-turn01='ssh orkun@192.168.202.157 -p 6353'
alias pp-kyc='ssh orkun@192.168.202.18 -p 6353'
alias pp-mkk='ssh orkun@192.168.202.20 -p 6353'
alias pp-rabbitmq='ssh orkun@192.168.202.14 -p 6353'
alias pp-redis='ssh orkun@192.168.202.15 -p 6353'
alias pp-runner='ssh orkun@192.168.202.16 -p 6353'
alias pp-turn='ssh orkun@192.168.202.12 -p 6353'
alias questdb-pp='ssh orkun@192.168.202.22 -p 6353'
alias test-app3='ssh orkun@192.168.201.27 -p 6353'
alias test-app1='ssh orkun@192.168.201.17 -p 6353'
alias test-app2='ssh orkun@192.168.201.19 -p 6353'
alias test-dns='ssh orkun@192.168.201.16 -p 6353'
alias blockchain-1='ssh orkun@192.168.201.22 -p 6353'
alias blockchain-2='ssh orkun@192.168.201.23 -p 6353'
alias kafka='ssh orkun@192.168.201.25 -p 6353'
alias questdb='ssh orkun@192.168.201.26 -p 6353'
alias prod-lb='ssh orkun@90.158.137.62 -p 6353'
alias test-lb='ssh orkun@192.168.201.13 -p 6353'
alias pp-lb='ssh orkun@90.158.137.60 -p 6353'
alias pp-lbl='ssh orkun@192.168.202.10 -p 6353'
alias test-mkk='ssh orkun@192.168.201.20 -p 6353'
alias keycloak='ssh orkun@172.16.10.3 -p 6353'
alias vpn='ssh deployer@172.16.10.2 -p 6353'
alias test-runner='ssh orkun@192.168.201.12 -p 6353'
alias test-tradingview='ssh orkun@192.168.201.19 -p 6353'
#alias prod-lb='ssh orkun@10.10.99.11 -p 6353'
alias router='ssh orkun@10.10.99.254 -p 6353'
alias mail='ssh -p6353 deployer@10.10.99.40'
alias test-db='ssh -p 6353 deployer@192.168.201.18'
alias bastion='ssh deployer@10.10.99.45'
alias siemconsole='ssh root@10.12.107.10'
alias infra-egress-01='ssh deployer@10.10.99.46'




find-wiki() {
  local target="${1:-.}"
  local days="${2:-1}"

find "$target" -type d -iname '.remember' -prune -o \
    -type f -mtime -"$days" \
    ! -path "$target/index.md" \
    ! -path "$target/log.md" \
    -print
}

export RIPGREP_CONFIG_PATH=~/.ripgreprc
eval "$(psychic zsh)"
# use GitKraken CLI (/usr/bin/gk) instead of oh-my-zsh git plugin gitk alias
unalias gk 2>/dev/null
export DONT_PROMPT_WSL_INSTALL=1

# Added by the Hunk installer (https://hunk.dev)
export PATH='/home/wacavitg/.hunk/bin':"$PATH"
