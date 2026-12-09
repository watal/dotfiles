# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/watal/.docker/bin"
# End of Docker Desktop section.

source "$HOME/.config/fish/aliases.fish"

# Android SDK
set -gx ANDROID_HOME $HOME/Library/Android/sdk

# Homebrew (Apple Silicon)
fish_add_path --move /opt/homebrew/bin /opt/homebrew/sbin

# Other tools
set -gx PATH \
    /Library/TeX/texbin \
    /Applications/Genymotion.app/Contents/MacOS/tools/ \
    $HOME/development/flutter/bin \
    $HOME/.cargo/bin \
    $ANDROID_HOME/tools \
    $ANDROID_HOME/platform-tools \
    $HOME/.krew/bin \
    $PATH

set -gx theme_display_user yes
set -gx LANG en_US
set -gx LC_ALL en_US.UTF-8
set -gx SHELL /opt/homebrew/bin/fish
set -gx EDITOR vim

# Virtualenv
set -gx WORKON_HOME $HOME/.virtualenvs
set -gx VIRTUALENVWRAPPER_PYTHON /opt/homebrew/bin/python3
set -gx VIRTUALENVWRAPPER_VIRTUALENV /opt/homebrew/bin/virtualenv

# Golang
set -gx GOPATH $HOME/src
set -gx PATH $GOPATH/bin $PATH

# tmux
set -x TMUX_TMPDIR /tmp
if test -n "$TMUX_PANE" -a "$TMUX_PANE_AUTORUN" != "0"
    ~/.tmux/plugins/tmux-logging/scripts/toggle_logging.sh
    set -x TMUX_PANE_AUTORUN 0
end

# kubernetes
set -gx KUBECONFIG "/Users/watal/ntnx"

# Custom color settings (iceberg)
set -g fish_color_normal 'c6c8d1'
set -g fish_color_command 'c6c8d1'
set -g fish_color_quote '89b8c2'
set -g fish_color_redirection '89b8c2'
set -g fish_color_end 'c6c8d1'
set -g fish_color_error 'e27878'
set -g fish_color_param '84a0c6'
set -g fish_color_comment '6b7089'
set -g fish_color_match 'ffffff' --background=3e445e
set -g fish_color_selection '89b8c2'
set -g fish_color_search_match '89b8c2'
set -g fish_color_operator '83a0c6'
set -g fish_color_escape '9ac684'
set -g fish_color_cwd '89b8c2'
set -g fish_color_autosuggestion '6b7089'
set -g fish_color_host 'c6c8d1'
set -g fish_color_user '89b8c2'
set -g fish_color_cansel '84a0c6'
set -g fish_color_history_current '89b8c2'
set -g fish_pager_color_completion 'c6c8d1'
set -g fish_pager_color_prefix 'c6c8d1' --bold
set -g fish_pager_color_description '9ac684'
set -g fish_pager_color_progress '9ac684' --bold
set -x KUBEBUILDER_ASSETS /Users/watal/Library/ApplicationSupport/io.kubebuilder.envtest/k8s/1.32.0-darwin-amd64/
set -gx PATH $PATH /usr/local/bin/etcd

# Created by `pipx` on 2026-02-03 00:47:04
set PATH $PATH /Users/watal/.local/bin
