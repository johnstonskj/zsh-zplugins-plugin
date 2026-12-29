# Module log

Simple logging capability to avoid dependencies.

## Overview

This module has **no** public interface, it is intended only to be called by
other modules. Other modules should depend on the `zsh-shlog`plugin` for more
full-featured logging. *shlog* is also by default a bootstrap plugin so it
should be available immediately for plugins to utilize.

### Variables

* **`ZPLUGINS_LOG`**: TBD
* **`ZPLUGINS_LOG_FILE`**: TBD

## Index

* [_zplugins_log_error](#zpluginslogerror)
* [_zplugins_log_warning](#zpluginslogwarning)
* [_zplugins_log_info](#zpluginsloginfo)
* [_zplugins_log_debug](#zpluginslogdebug)
* [_zplugins_log_trace](#zpluginslogtrace)
* [_zplugins_logfmt_array](#zpluginslogfmtarray)
* [_zplugins_logfmt_assoc_array](#zpluginslogfmtassocarray)

## Plugin-Public Functions

These are all **internal** functions used across the zplugin plugin, it should **not** be used
by any other plugin.

### _zplugins_log_error

Log a message, at level `_ZPLOG_LEVEL_ERROR`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_warning

Log a message, at level `_ZPLOG_LEVEL_WARNING`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_info

Log a message, at level `_ZPLOG_LEVEL_INFO`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_debug

Log a message, at level `_ZPLOG_LEVEL_DEBUG`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_trace

Log a message, at level `_ZPLOG_LEVEL_TRACE`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_logfmt_array

Log a message, at level `_ZPLOG_LEVEL_ERROR`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_logfmt_assoc_array

Log a message, at level `_ZPLOG_LEVEL_ERROR`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

