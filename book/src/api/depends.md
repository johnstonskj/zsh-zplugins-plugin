# Module depends

Plugin dependency management.

## Overview

This module provides for plgins to declare dependencies which should be loaded prior
to the primary plugin. This list of dependencies is stored in the plugin's context
with the key `dependencies`.

## Index

* [@zplugins_declare_plugin_dependencies](#zpluginsdeclareplugindependencies)
* [@zplugins_plugin_dependencies](#zpluginsplugindependencies)

### @zplugins_declare_plugin_dependencies

#### Arguments

* **$1** (string): The plugin's name.
* **$2** (string): An array of names of the plugins that the named plugin depends on.

### @zplugins_plugin_dependencies

#### Arguments

* **$1** (string): The plugin's name.

#### Output on stdout

* The array of names of the plugins that the named plugin depends on.

