# Introduction

This book describes `zplugins-plugin` or `zps`, which like Saturday night live's
[*Shimmer*](https://snltranscripts.jt.org/75/75ishimmer.phtml) is a *dessert
topping **and** a floor wax* but in this case it's both a *Zshell plugin **and**
Zshell plugin manager*. Of course, by plugin and manager we use the definitions
in [Zsh Plugin Standard](https://wiki.zshell.dev/community/zsh_plugin_standard).

When used as a plugin with a plugin manager such as
[Sheldon](https://github.com/rossmacarthur/sheldon) it follows all Zshell plugin
standard behavior and can itself load it's own lightweight plugins.

Alternatively, when used as a manager it's own plugins are simple, lightweight,
convention based but composable. Manager command-line tools are prefixed with
`zps-` for **zp**lugin**s**, the name usually used when using it as a manager.

## Goals

Let's start with the things `zps` is *not*,

* *fast*; it's a bunch of shell scripts, speed is not a reasonable option and if
  that's something you need perhaps look at
  [sheldon](https://github.com/rossmacarthur/sheldon) a shell manager written in
  Rust.
*

## Features

TBD
