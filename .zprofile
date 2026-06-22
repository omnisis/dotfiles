#-------- XDG CONFIG musg be set first ------- 
if [[ -z "$XDG_CONFIG_HOME" ]]
then
	export XDG_CONFIG_HOME="$HOME/.config"
fi

if [[ -d "$XDG_CONFIG_HOME/zsh" ]]
then
	export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi

# ------- XDG Base directories ----------
export XDG_CACHE_HOME="$XDG_CONFIG_HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"


# ------- Editor ----------
export EDITOR="nvim"
export VISUAL="nvim"

#------- GPG --------
export GPG_TTY=$(tty)

#------- PATH ------- 
# path_prepend - adds a path to the beginning of the system PATH idempotently.
function path_prepend() {
	p="$1"
	case ":${PATH}:" in
		*:$p:*)
			;; 
		*)
			export PATH="$p:$PATH"
			;;
	esac
}


# path_append - adds a path to the end of the system PATH idempotently.
function path_append() {
	p="$1"
	case ":${PATH}:" in
		*:$p:*)
			;; 
		*)
			export PATH="$PATH:$p"
			;;
	esac
}

export PATH="$HOME/.local/bin:$PATH"

# We use Bob (https://github.com/MordechaiHadad/bob) to manage our installed Nvim versions
path_prepend "$HOME/.local/share/bob/nvim-bin/"
path_prepend "$HOME/.cargo/bin"
