# # @name: Module metrics

# @brief: Metric utility functions for shell scripts.

## Overview

TBD

### Paths

```bnf
path ::= kind '/' scope '/' name
kind ::= ( counter | numeric | timer ) ':'
scope ::= id
name ::= id
id ::= ALPHA ( ALPHANUM | '-' | '_' )*
```

### Variables

* `ZPLUGINS_NO_METRICS`: The value `1` turns off the metrics facility, default is `0`.
* `ZPLUGINS_METRICS`: The storage for metric data, an associative array from metric _path_
to value.

## Index

* [zplugins_metrics_set_numeric](#zpluginsmetricssetnumeric)
* [zplugins_metrics_add_numeric](#zpluginsmetricsaddnumeric)
* [zplugins_metrics_sub_numeric](#zpluginsmetricssubnumeric)
* [zplugins_metrics_numeric_value](#zpluginsmetricsnumericvalue)
* [zplugins_metrics_start_timer](#zpluginsmetricsstarttimer)
* [zplugins_metrics_stop_timer](#zpluginsmetricsstoptimer)
* [zplugins_metrics_timer_value](#zpluginsmetricstimervalue)
* [zplugins_metrics_set_counter](#zpluginsmetricssetcounter)
* [zplugins_metrics_inc_counter](#zpluginsmetricsinccounter)
* [zplugins_metrics_dec_counter](#zpluginsmetricsdeccounter)
* [zplugins_metrics_counter_value](#zpluginsmetricscountervalue)
* [zplugins_metrics_scopes](#zpluginsmetricsscopes)
* [zplugins_metrics_scope_names](#zpluginsmetricsscopenames)
* [zplugins_metrics_scope_count](#zpluginsmetricsscopecount)
* [zplugins_metrics_scope_sum](#zpluginsmetricsscopesum)
* [zplugins_metrics_scope_min](#zpluginsmetricsscopemin)
* [zplugins_metrics_scope_max](#zpluginsmetricsscopemax)
* [zplugins_metrics_scope_average](#zpluginsmetricsscopeaverage)
* [zplugins_metrics_scope_median](#zpluginsmetricsscopemedian)
* [zplugins_metrics_startup_metrics](#zpluginsmetricsstartupmetrics)

## Numeric Metrics

TBD

### zplugins_metrics_set_numeric

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name
* **$3** (number): The metric value to set

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_add_numeric

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name
* **$3** (number): The value to add to the current metric

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_sub_numeric

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name
* **$3** (number): The value to subtract from the current metric

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_numeric_value

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name

#### Output on stdout

* The value current metric value

## Timer Metrics

TBD

### zplugins_metrics_start_timer

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_stop_timer

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_timer_value

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name

#### Output on stdout

* The value current timer value

## Counter Metrics

TBD

### zplugins_metrics_set_counter

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name
* **$3** (number): The _optional_ value to set the counter, with a default of `1`.

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_inc_counter

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name
* **$3** (number): The _optional_ value to increment the counter, with a default of `1`.

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_dec_counter

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name
* **$3** (number): The _optional_ value to decrement the counter, with a default of `1`.

#### Variables set

* ZPLUGINS_METRICS

### zplugins_metrics_counter_value

#### Arguments

* **$1** (string): The metric scope
* **$2** (string): The metric name

#### Variables set

* ZPLUGINS_METRICS

#### Output on stdout

* The value current counter value

## Scope Functions

TBD

### zplugins_metrics_scopes

_Function has no arguments._

### zplugins_metrics_scope_names

#### Arguments

* **$1** (string): The metric scope

### zplugins_metrics_scope_count

#### Arguments

* **$1** (string): The metric scope

### zplugins_metrics_scope_sum

#### Arguments

* **$1** (string): The metric scope

### zplugins_metrics_scope_min

#### Arguments

* **$1** (string): The metric scope

### zplugins_metrics_scope_max

#### Arguments

* **$1** (string): The metric scope

### zplugins_metrics_scope_average

#### Arguments

* **$1** (string): The metric scope

### zplugins_metrics_scope_median

#### Arguments

* **$1** (string): The metric scope

## Diagnostic Functions

TBD

### zplugins_metrics_startup_metrics

#### Arguments

* **$1** (string): The metric scope

