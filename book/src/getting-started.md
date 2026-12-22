# Getting Started

## Install

TBD

## Basic Config Changes

TBD

### Zshenv

```zsh
ZPLUGINS_PLUGIN_HOME=${XDG_DATA_HOME:-${HOME}/.local/share}/zsh/plugins
source "${ZPLUGINS_PLUGIN_HOME}/zsh-zplugins-plugin/zplugins.manager.zsh"
@zplugins_manager_init
```

### Zshrc

```zsh
zplugins=(
    completion
    getopt
    history
    starship
    zoxide
)

@zplugins_load_all

# Make this about the last thing...
eval "$(@zplugins_deferred_eval_for_all_plugins)"
```
