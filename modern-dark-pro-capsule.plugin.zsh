# ------------------------------------------------------------------------------
# Modern Dark Pro Capsule - Zsh Plugin Entrypoint
# Enables loading via Zsh plugin managers (Zinit, Antidote, Antigen, Zimfw,
# Zplug, Sheldon) or standalone Zsh without requiring Oh My Zsh.
# ------------------------------------------------------------------------------

0="${ZERO:-${${0:#$ZSH_ARGZERO}:-${(%):-%N}}}"
0="${${(M)0:#/*}:-$PWD/$0}"

source "${0:h}/modern-dark-pro-capsule.zsh-theme"
