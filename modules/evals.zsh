# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module evals
# @brief Plugin profile discovery.
#
# ### Variables
#
# * **`ZPLUGINS_PROFILE`**: A profile name that can be used to conditionally load modules, 
#     based on the active profile. Typically 'home', 'work', or 'default'.
#

###################################################################################################
# Public Functions

#
# @description 
#
# Add the eval expression to the plugin for evaluation at zshrc completion. This
# function is used when the plugin name is the same as the command to execute later.
#
# @arg $1 string The plugin's name, also taken to be the executable to call.
# @arg $@ string The arguments for the deferred command.
#
# @example
#   zplugins_register_deferred_self starship init zsh
#
zplugins_register_deferred_self() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    shift

    zplugins_register_deferred_eval ${plugin_name} ${plugin_name} ${@}
    return $?
}
zplugins_remember_fn zplugins zplugins_register_deferred_self

#
# @description 
#
# Add the eval expression to the plugin for evaluation at zshrc completion.
#
# @arg $1 string The plugin's name.
# @arg $@ string The expression to eval.
#
# @example
#   zplugins_register_deferred_self intelli_shell intelli-shell --zsh
#
zplugins_register_deferred_eval() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    shift
    local eval_expression="${*}"

    _zplugins_log_info ${plugin_name} "storing deferred evaluation expression: '${eval_expression}'"

    _zplugins_plugin_ctx_set "${plugin_name}" deferred "${eval_expression}"

    return 0
}
zplugins_remember_fn zplugins zplugins_register_deferred_eval

#
# @description 
#
# Remove the eval expression to the plugin for evaluation at zshrc completion.
#
# @arg $1 string The plugin's name.
#
zplugins_unregister_deferred_eval() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    
   _zplugins_plugin_ctx_set "${plugin_name}" deferred ""

    return 0
}
zplugins_remember_fn zplugins zplugins_unregister_deferred_eval

#
# @description 
#
# Returns success if the plugin has a registered deferred evaluation expression.
#
# @arg $1 string The plugin's name.
#
zplugins_plugin_has_deferred_eval() {
    builtin emulate -L zsh

    local plugin_name="${1}"

    [ -n "${eval_expression}" ]
}
zplugins_remember_fn zplugins zplugins_plugin_has_deferred_eval

#
# @description 
#
# Returns the plugin's registered deferred evaluation expression.
#
# @arg $1 string The plugin's name.
# @stdout An eval-able expression.
#
zplugins_deferred_eval_for_plugin() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    local eval_expression=$(_zplugins_plugin_ctx_get ${plugin_name} deferred)

    echo "${eval_expression}"
}
zplugins_remember_fn zplugins @zplugins_deferred_eval_for_plugin

#
# @description 
#
# Returns an expression containing all loaded plugin's registered deferred evaluation expression.
#
# @stdout An eval-able expression.
#
zplugins_deferred_eval_for_all_plugins() {
    cat << EOF
for plugin in $(zplugins_loaded_plugin_names) ; do
    local eval_expr="\$(zplugins_deferred_eval_for_plugin \${plugin})"
    if [[ -n "\${eval_expr}" ]]; then
        zplugins_metrics_start_timer plugin-eval \${plugin}
        _zplugins_log_info \${plugin} "running deferred evaluation expression '\${eval_expr}'"
        local -a eval_cmd=(\${=eval_expr})
        local output=\$(\${eval_cmd[@]})
        local -i errno=\$?
        if [[ \$errno -eq 0 ]]; then
            eval "\${output}"
        else
            _zplugins_log_error \${plugin} "deferred evaluation failed; command: \${eval_expr}, errno: \$errno, output: ${output}"
        fi
        zplugins_metrics_stop_timer plugin-eval \${plugin}
    fi
done
EOF
}
zplugins_remember_fn zplugins zplugins_deferred_eval_for_all_plugins
