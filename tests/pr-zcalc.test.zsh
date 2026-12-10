#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin helpers
load_plugin pr-zcalc

psvar=( 7 )
run_hooks
assert_eq ' 7 >' "$(plain "$pr_zcalc")" 'default symbol'

PR_ZCALC_SYMBOL='»'
run_hooks
assert_eq ' 7 »' "$(plain "$pr_zcalc")" 'PR_ZCALC_SYMBOL set after load is used'

harness_finish
