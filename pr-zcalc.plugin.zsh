#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_ZCALC_SYMBOL:=>}

typeset -g pr_zcalc=''

@pr-zcalc() {
  pr_zcalc=" %{${c[red]}%}%1v%{${c[reset]}%} %{${c[green]}%}${PR_ZCALC_SYMBOL}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd @pr-zcalc
