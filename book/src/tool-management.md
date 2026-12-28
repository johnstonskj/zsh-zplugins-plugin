# Tool Management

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
