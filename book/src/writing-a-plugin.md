# Writing a Plugin

## The Hello World Plugin

```bash
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name hello
# @brief Hello world plugin
# @version 0.0.1
#

echo Hello World
```

## Miniml Plugin Skeleton

```bash
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name hello
# @brief Hello world plugin
# @version 0.0.2
#

###############################################################################
# Globals Variables.
#

typeset -gi EC_SUCCESS

###############################################################################
# Plugin lifecycle functions.
#

#
# @description Currently this plugin has no initialization logic.
# @noargs
#
foo_plugin_init() {
    builtin emulate -L zsh

    return ${EC_SUCCESS}
}

#
# @description Currently this plugin has no unload logic.
# @noargs
foo_plugin_unload() {
    builtin emulate -L zsh

    return ${EC_SUCCESS}
}
```

## Managing Environment Variables

```bash
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name hello
# @brief Hello world plugin
# @version 0.0.3
#
# ### Variables
#
# * **ASTRONOMICAL_BODY**; 
#

###############################################################################
# Globals Variables.
#

typeset -gi EC_SUCCESS
typeset -g ASTRONOMICAL_BODY

###############################################################################
# Plugin lifecycle functions.
#

hello_plugin_init() {
    builtin emulate -L zsh

    zplugins_envvar_save hello ASTRONOMICAL_BODY
    ASTRONOMICAL_BODY="${ASTRONOMICAL_BODY:-World}"
    echo "Hello ${ASTRONOMICAL_BODY}"

    return ${EC_SUCCESS}
}

hello_plugin_unload() {
    builtin emulate -L zsh

    echo "Goodbye ${ASTRONOMICAL_BODY}"
    zplugins_envvar_restore hello ASTRONOMICAL_BODY

    return ${EC_SUCCESS}
}
```

## Adding Dependencies

TBD

```bash
zplugins_declare_plugin_dependencies hello shlog
```

## Plugin Functions

TBD

```bash
function hello_do_something() {
    return 0
}
zplugins_remember_fn hello hello_do_something
```

## Binary Directories

TBD

## Function Directories

TBD

## Generate Completion

TBD

```bash
completion_generate_local_file_from starship completions zsh
```

## Deferred Evaluation

TBD

```bash
zplugins_register_deferred_eval starship '$(starship init zsh)'
```

```bash
eval "$(zplugins_deferred_eval_for_all_plugins)"
```

```bash
for plugin in zplugins shlog paths xdg bat starship zoxide ; do
    local eval_expr="$(zplugins_deferred_eval_for_plugin ${plugin})"
    if [[ -n "${eval_expr}" ]]; then
        _zplugins_log_trace ${plugin} "running deferred evaluation expression '${eval_expr}'"
        eval "eval \"${eval_expr}\""
    fi
done
```
