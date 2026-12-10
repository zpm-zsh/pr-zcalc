#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

typeset -g pr_zcalc=" %{${c[red]}%}%1v%{${c[reset]}%} %{${c[green]}%}>%{${c[reset]}%}"
