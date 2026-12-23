# Module evals

Plugin profile discovery.

## Overview

Add the eval expression to the plugin for evaluation at zshrc completion.

## Index

* [@zplugins_register_deferred_eval](#zpluginsregisterdeferredeval)
* [@zplugins_unregister_deferred_eval](#zpluginsunregisterdeferredeval)
* [@zplugins_plugin_has_deferred_eval](#zpluginspluginhasdeferredeval)
* [@zplugins_deferred_eval_for_plugin](#zpluginsdeferredevalforplugin)
* [@zplugins_deferred_eval_for_all_plugins](#zpluginsdeferredevalforallplugins)

### @zplugins_register_deferred_eval

Add the eval expression to the plugin for evaluation at zshrc completion.

#### Arguments

* **$1** (string): The plugin's name.
* **$2** (string): The expression to eval.

### @zplugins_unregister_deferred_eval

Remove the eval expression to the plugin for evaluation at zshrc completion.

#### Arguments

* **$1** (string): The plugin's name.
* **$2** (string): The expression to eval.

### @zplugins_plugin_has_deferred_eval

Returns success if the plugin has a registered deferred evaluation expression.

#### Arguments

* **$1** (string): The plugin's name.

### @zplugins_deferred_eval_for_plugin

Returns the plugin's registered deferred evaluation expression.

#### Arguments

* **$1** (string): The plugin's name.

#### Output on stdout

* An eval-able expression.

### @zplugins_deferred_eval_for_all_plugins

Returns an expression containing all loaded plugin's registered deferred evaluation expression.

#### Output on stdout

* An eval-able expression.

