# Module zps_log

Simple logging capability to avoid dependencies.

## Overview

This module has **no** public interface, it is intended only to be called by other modules 
within zplugins. Other modules should use the API in the `log` module on which this is built.

## Index

* [_zplugins_log_error](#zpluginslogerror)
* [_zplugins_log_warning](#zpluginslogwarning)
* [_zplugins_log_info](#zpluginsloginfo)
* [_zplugins_log_debug](#zpluginslogdebug)
* [_zplugins_log_trace](#zpluginslogtrace)

## Plugin-Public Functions

These are all **internal** functions used across the zplugin plugin, they should **not** be used
by any other plugin. Each of these functions prepends the context key for the named plugin to
the log message.

### _zplugins_log_error

Log a message, at level `LOG_LEVEL_ERROR`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_warning

Log a message, at level `LOG_LEVEL_WARNING`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_info

Log a message, at level `LOG_LEVEL_INFO`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_debug

Log a message, at level `LOG_LEVEL_DEBUG`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

### _zplugins_log_trace

Log a message, at level `LOG_LEVEL_TRACE`, on behalf of the plugin named `${1}`, with the
provided message.

#### Arguments

* **$1** (string): The source plugin's name
* **...** (any): The content of the log message

