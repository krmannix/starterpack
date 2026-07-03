# Build fzf-tab's binary module once; without it, fzf-tab falls back to a
# fragile zsh parser that can break completion (e.g. on git branches).
(( $+functions[build-fzf-tab-module] )) || return 1
[[ -f $FZF_TAB_HOME/modules/Src/aloxaf/fzftab.so || -f $FZF_TAB_HOME/modules/Src/aloxaf/fzftab.bundle ]] && return 0
[[ -f $FZF_TAB_HOME/modules/.build-attempted ]] && return 0
touch $FZF_TAB_HOME/modules/.build-attempted
echo "fzf-tab: building binary module (one-time setup)..."
build-fzf-tab-module
