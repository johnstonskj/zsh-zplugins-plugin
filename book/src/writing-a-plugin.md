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

## Minimal Managed Plugin

```bash
# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name hello
# @brief Hello world plugin
# @version 0.0.2
#

###############################################################################
# Globals Variables.

typeset -gi EC_SUCCESS

###############################################################################
# Plugin lifecycle functions.

# @description Currently this plugin has no initialization logic.
# @noargs
#
hello_plugin_init() {
    builtin emulate -L zsh

    return ${EC_SUCCESS}
}

# @description Currently this plugin has no unload logic.
# @noargs
hello_plugin_unload() {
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
# * **ASTRONOMICAL_BODY**; the name of the body to greet.
#

###############################################################################
# Globals Variables.

typeset -gi EC_SUCCESS
typeset -g ASTRONOMICAL_BODY

###############################################################################
# Plugin lifecycle functions.

#
# @description Store the `ASTRONOMICAL_BODY` and issue a greeting
# @noargs
#
hello_plugin_init() {
    builtin emulate -L zsh

    zplugins_envvar_save hello ASTRONOMICAL_BODY
    ASTRONOMICAL_BODY="${ASTRONOMICAL_BODY:-World}"
    echo "Hello ${ASTRONOMICAL_BODY}"

    return ${EC_SUCCESS}
}

#
# @description Restore the `ASTRONOMICAL_BODY` and issue a farewell
# @noargs
#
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

```bash
#
# @description Store the `ASTRONOMICAL_BODY` and issue a greeting
# @noargs
#
hello_plugin_init() {
    builtin emulate -L zsh

    log_trace "Saving ASTRONOMICAL_BODY; '${ASTRONOMICAL_BODY}' || 'World'"

    zplugins_envvar_save hello ASTRONOMICAL_BODY
    ASTRONOMICAL_BODY="${ASTRONOMICAL_BODY:-World}"
    echo "Hello ${ASTRONOMICAL_BODY}"

    return ${EC_SUCCESS}
}
```

## Plugin Functions

TBD

```bash
function _hello_greeting() {
    local prefix="${1}"
    log_trace "_greeting '${ASTRONOMICAL_BODY}' with '${prefix}'"
    echo "${prefix} ${ASTRONOMICAL_BODY}"
    return 0
}
zplugins_remember_fn hello hello_say_hello

function hello_say_hello() {
    return _hello_greeting Hello
}
zplugins_remember_fn hello hello_say_hello

function hello_say_goodbye() {
    return _hello_greeting Goodbye
}
zplugins_remember_fn hello hello_say_goodbye
```

## Define Aliases

TBD
