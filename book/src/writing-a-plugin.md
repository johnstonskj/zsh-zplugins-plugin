# Writing a Plugin

## Miniml Plugin Skeleton

```bash
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name foo
# @brief An example plugin
# @version 0.0.1
#

###################################################################################################
# @section lifecycle
# @description Plugin lifecycle functions.
#

# @internal
foo_plugin_init() {
    builtin emulate -L zsh

    return 0
}
@zplugins_remember_fn foo foo_plugin_init

# @internal
foo_plugin_unload() {
    builtin emulate -L zsh

    return 0
}
@zplugins_remember_fn foo foo_plugin_unload
```
