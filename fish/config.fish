set fish_greeting

set -gx DOTNET_CLI_TELEMETRY_OPTOUT 1

set -gx ZVM_INSTALL "$HOME/.zvm/self"
fish_add_path "$HOME/.zvm/bin"
fish_add_path "$ZVM_INSTALL/"

fish_add_path -aP "$HOME/.local/bin" "$HOME/bin"
fish_add_path -pP "$HOME/.dotnetup"
fish_add_path -aP "$HOME/.dotnet/tools"
fish_add_path -aP "$HOME/.aspire/bin"

if test -x "$HOME/.dotnetup/dotnetup"
    $HOME/.dotnetup/dotnetup env script --shell fish --dotnet --dotnetup | source
end

if status is-interactive
# Commands to run in interactive sessions can go here
end

starship init fish | source


# Added by Antigravity CLI installer
set -gx PATH "/home/msiarko/.local/bin" $PATH
