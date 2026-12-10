#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_ZCALC_SYMBOL:='>'}

typeset -g pr_zcalc=''

_pr_zcalc() {
  pr_zcalc=" %{${c[red]}%}%1v%{${c[reset]}%} %{${c[green]}%}${PR_ZCALC_SYMBOL//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_zcalc
_pr_zcalc
