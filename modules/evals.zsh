# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module evals
# @brief Plugin profile discovery.
#
# ### Variables
#
# * **ZPLUGINS_PROFILE**: A profile name that can be used to conditionally load modules, 
#     based on the active profile. Typically 'home', 'work', or 'default'.
#

#
# @description Add the eval expression to the plugin for evaluation at zshrc completion.
#
# @arg $1 string The plugin's name.
# @arg $2 string The expression to eval.
#
@zplugins_register_deferred_eval() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    shift
    local eval_expression="${*}"

    .zplugins_plugin_ctx_set "${plugin_name}" deferred "${eval_expression}"

    return 0
}
@zplugins_remember_fn zplugins @zplugins_register_deferred_eval

#
# @description Remove the eval expression to the plugin for evaluation at zshrc completion.
#
# @arg $1 string The plugin's name.
# @arg $2 string The expression to eval.
#
@zplugins_unregister_deferred_eval() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    shift
    local eval_expression="${*}"
    
   .zplugins_plugin_ctx_set "${plugin_name}" deferred ""

    return 0
}
@zplugins_remember_fn zplugins @zplugins_unregister_deferred_eval

#
# @description Returns success if the plugin has a registered deferred evaluation expression.
#
# @arg $1 string The plugin's name.
#
@zplugins_plugin_has_deferred_eval() {
    builtin emulate -L zsh

    local plugin_name="${1}"

    [ -n "${eval_expression}" ]
}
@zplugins_remember_fn zplugins @zplugins_plugin_has_deferred_eval

#
# @description Returns the plugin's registered deferred evaluation expression.
#
# @arg $1 string The plugin's name.
# @stdout An eval-able expression.
#
@zplugins_deferred_eval_for_plugin() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    local eval_expression=$(.zplugins_plugin_ctx_get ${plugin_name} deferred)

    echo "${eval_expression}"
}
@zplugins_remember_fn zplugins @zplugins_deferred_eval_for_plugin

#
# @description Returns an expression containing all loaded plugin's registered deferred evaluation expression.
#
# @stdout An eval-able expression.
#
@zplugins_deferred_eval_for_all_plugins() {
    cat << EOF
for plugin in $(@zplugins_loaded_plugin_names) ; do
    local eval_expr="\$(@zplugins_deferred_eval_for_plugin \${plugin})"
    if [[ -n "\${eval_expr}" ]]; then
        .zplugins_log_trace ${plugin} "running deferred evaluation expression '\${eval_expr}'"
        eval "eval \"\${eval_expr}\""
    fi
done
EOF
}
@zplugins_remember_fn zplugins @zplugins_deferred_eval_for_all_plugins
