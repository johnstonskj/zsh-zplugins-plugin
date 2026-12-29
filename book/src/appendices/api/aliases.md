# Module aliases

Manage plugin-defined aliases.

## Overview

This module provides the ability to define an alias within the scope of a plugin
so that when the plugin is unloaded the alias is also removed. A plugin may call
`@zplugins_define_alias` either during their `_init` function or during plugin
sourcing.

This allows for safe use of aliases, a useful shell feature, without the need to
bloat startup files with a list of definitions.

## Index

* [zplugins_define_alias](#zpluginsdefinealias)
* [zplugins_unalias_all](#zpluginsunaliasall)

### zplugins_define_alias

Define the alias (name and value) and add the alias name to the plugin's context
to allow it's removal later.

Generally this is called by the plugin's init function.

#### Example

```bash
@zplugins_define_alias shdoc 'shdoc-all'\
   'for file in *.zsh; do shdoc ${file} > ${file:r}.md; done'
```

#### Arguments

* **$1** (string): The plugin's name.
* **$2** (string): The name of the alias.
* **...** (any): The value to expand into.

#### See also

* [@zplugins_unalias_all](#zpluginsunaliasall)

### zplugins_unalias_all

Remove all aliases remembered for the named plugin. Usually this is called by
the plugin's unload function.

Generally this is not called by a plugin, under most circumstances when a plugin
is unloaded the manager will call this if any aliases are defined.

#### Arguments

* **$1** (string): The plugin's name.

#### See also

* [@zplugins_define_alias](#zpluginsdefinealias)

