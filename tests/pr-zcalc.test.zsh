#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-zcalc

psvar=( 7 )
assert_eq ' %1v >' "$(print -r -- "$pr_zcalc" | sed 's/%{[^}]*%}//g')" 'value is built at load, before the first precmd'
run_hooks
assert_eq ' 7 >' "$(plain "$pr_zcalc")" 'default symbol'

PR_ZCALC_SYMBOL='»'
run_hooks
assert_eq ' 7 »' "$(plain "$pr_zcalc")" 'PR_ZCALC_SYMBOL set after load is used'

PR_ZCALC_SYMBOL='%'
run_hooks
assert_match '%' "$(plain "$pr_zcalc")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_zcalc" | grep -c '%{')" 'a literal % does not open a prompt escape'

harness_finish
