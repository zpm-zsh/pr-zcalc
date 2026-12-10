#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-zcalc

psvar=( 7 )
assert_eq ' %1v >' "$(print -r -- "$pr_zcalc" | sed 's/%{[^}]*%}//g')" 'value is built at load, before the first precmd'
run_hooks
assert_eq ' 7 >' "$(plain "$pr_zcalc")" 'default symbol'

PR_ZCALC_SYMBOL='»'
run_hooks
assert_eq ' 7 »' "$(plain "$pr_zcalc")" 'PR_ZCALC_SYMBOL set after load is used'

harness_finish
