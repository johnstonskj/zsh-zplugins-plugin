# Appendix: My Startup Files

## Zshenv

```zsh
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-

############################################################################
# Bootstrap
############################################################################

export ZDOTDIR=${ZDOTDIR:-${HOME}}

export XDG_PROJECT_HOME=${XDG_PROJECT_HOME:-${HOME}/Projects}
export XDG_LOCAL_ROOT=${HOME}/.local

ZPLUGINS_PLUGIN_HOME=${XDG_DATA_HOME:-${HOME}/.local/share}/zsh/plugins
source "${ZPLUGINS_PLUGIN_HOME}/zsh-zplugins-plugin/zplugins.manager.zsh"

############################################################################
# Start Here
############################################################################

export SHLOG_LEVEL=1 # Errors only

log_scope_enter "zshenv"

###########################################################################
# Sessions
############################################################################

# This disables the save/restore mechanism as a whole, at least on macos:
export SHELL_SESSIONS_DISABLE=1

############################################################################
# Top-level paths
############################################################################

log_scope_enter "paths"

path_append_if_exists /usr/local/bin
path_append_if_exists /usr/local/sbin
path_prepend_if_exists ${XDG_LOCAL_ROOT}/bin

man_path_append_if_exists /usr/local/man

log_scope_exit "paths"

############################################################################
# Configure Zsh directories
############################################################################

log_scope_enter "zsh-dirs"

export ZSH_CACHE_HOME=$(xdg_cache_for zsh)
if [[ ! -d ${ZSH_CACHE_HOME} ]]; then
    mkdir -p ${ZSH_CACHE_HOME}
fi

export ZSH_COMPDUMP="${ZSH_CACHE_HOME}/zcompdump"
if [[ ! -d ${ZSH_COMPDUMP} ]]; then
    mkdir -p ${ZSH_COMPDUMP}
fi

export ZSH_STATE_HOME=$(xdg_state_for zsh)
if [[ ! -d ${ZSH_STATE_HOME} ]]; then
    mkdir -p ${ZSH_STATE_HOME}
fi

log_scope_exit "zsh-dirs"

log_scope_exit "zshenv"
```

## Zshrc

```zsh
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-

log_scope_enter zshrc

############################################################################
# Core/Standard Environment Variables
############################################################################

log_scope_enter "archflags"

export ARCHFLAGS="-arch $(uname -m)"

log_scope_exit "archflags"

############################################################################
# Plugin Management (zplugins & Sheldon)
############################################################################

log_scope_enter plugins

CODE_PUPPY_NAME=dipshit

zplugins=(
    bat
    brew
    bun
    cargo
    completion
    emacs
    eza
    fzf
    getopt
    gh
    git
    gnupg
    gsed
    guile
    hd
    history
    intelli_shell
    less
    llvm
    mcfly
    mise
    myip
    openssh
    racket
    ruby
    rust
    rvm
    starship
    todo
    vim
    xcode
    zoxide
)

if [[ "${ZPLUGINS_PROFILE}" == "work" ]]  ; then
    zplugins+=(
        code_puppy
        gcloud
    )
fi

@zplugins_load_all

eval "$(sheldon source)"

log_scope_exit plugins

############################################################################
# Run deferred eval expressions
############################################################################

log_scope_enter evals

eval "$(@zplugins_deferred_eval_for_all_plugins)"

log_scope_exit evals

############################################################################
# Done
############################################################################

log_scope_exit zshrc
```
