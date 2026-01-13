$env.EDITOR = "nvim"
alias sps = sudo pacman -S
alias spss = sudo pacman -Ss
alias spr = sudo pacman -R
alias sprsc = sudo pacman -Rsc
# zellij
alias zl = zellij 
alias hx = helix


# PATH variable

use std/util "path add"

path add "~/.opam/default/bin/"
path add "~/.ghcup/bin/"
path add "~/.elan/bin/"



# About yazi
def --env y [...args] {
	let tmp = (mktemp -t "yazi-cwd.XXXXXX")
	^yazi ...$args --cwd-file $tmp
	let cwd = (open $tmp)
	if $cwd != "" and $cwd != $env.PWD {
		cd $cwd
	}
	rm -fp $tmp
}




# Source - https://stackoverflow.com/a
# Posted by Tyarel, modified by community. See post 'Timeline' for change history
# Retrieved 2026-01-05, License - CC BY-SA 4.0
opam env --shell=powershell | parse "$env:{key} = '{val}'" | transpose -rd | load-env


# fix ssh git@github.com ??? why that works
$env.__NV_DISABLE_EXPLICIT_SYNC = 1


$env.ANTHROPIC_API_KEY = "sk-aa679b0c51da4a74907d5eab7b17c8ba"
$env.ANTHROPIC_BASE_URL = 'http://127.0.0.1:8045'


source ~/.zoxide.nu
source $"($nu.cache-dir)/carapace.nu"


# https://home.codevoid.de/posts/2019-04-27_Manage_dotfiles_with_git.html
# ********************************************************************************
# dotfiles management

const DOTFILES_GIT_DIR = $"($nu.home-path)/.dotfiles_git/"

if ( ( $DOTFILES_GIT_DIR | path exists ) and ( $env.PWD == $nu.home-path )) {
    dotfiles config --local status.showUntrackedFiles no
}

def --wrapped dotfiles [...rest] {
  git --git-dir=$"($nu.home-path)/.dotfiles_git" --work-tree=$"($nu.home-path)" ...$rest
}


def dotfiles-update [] {
  dotfiles add -u;
  dotfiles commit -m $"Update $(date now)"
}

def cs [x: string] {
  curl $"cheat.sh/($x)"
}



