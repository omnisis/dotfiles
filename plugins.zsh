ZPLUGINDIR="${ZDOTDIR:-$HOME/.config/zsh}/plugins"

if ! functions git-url-parse>/dev/null 2>&1; then
    source "${0:A:h}/git-url.zsh"
fi

_zplugin_parse_git_url() {
    local url="${1%.git}" scheme domain namespace reponame

    if [[ $url =~ ^((https?|git|ssh)://|git@)?([^/@:]+)(:[0-9]+)?[/:@]([^/]+)/(.+)$ ]]; then
        scheme="${match[2]:-https}"
        scheme="${scheme//:\/\//}"
        scheme="${scheme//@/}"
        domain="${match[3]}"
        namespace="${match[5]}"
        reponame="${match[6]}"
    else
        echo "Error: Could not parse URL: $url" >&2
        return 1
    fi

    typeset -A repo
    repo=(scheme "$scheme" domain "$domain" namespace "$namespace" reponame "$reponame")
}

_zplugin_load() {
    local spec="${1:?usage: _zplugin_load <plugin-spec>}"

    if [[ "$spec" == local:* ]]; then
        local plugin_path="${ZPLUGINDIR}/${spec#local:}"
        if [[ -d "$plugin_path" ]]; then
            local s=("$plugin_path"/*.plugin.zsh(N))
            [[ -z "$s" ]] && s=("$plugin_path"/*.zsh(N))
            [[ -n "$s" ]] && source "$s" || {
                echo "ERROR: no plugin script in $plugin_path" >&2; return 1
            }
        else
            echo "ERROR: local plugin not found: $plugin_path" >&2; return 1
        fi
        return 0
    fi

    local parsed
    parsed=$(git-url-parse "$spec") || return 1
    eval "$parsed"

    local plugin_path="${ZPLUGINDIR}/${namespace}/${repo}"
    local clone_url="${spec%.git}.git"

    if [[ ! -d "$plugin_path" ]]; then
        mkdir -p "${plugin_path:h}"
        echo "Installing ${namespace}/${repo}..."
        #echo "running cmd: git clone --depth=1 $clone_url $plugin_path"
        mkdir -p "$plugin_path"
        git clone --depth=1 "$clone_url" "$plugin_path" || {
            echo "ERROR: failed to install ${namespace}/${repo}" >&2; return 1
        }
    fi

    local s
    for s in \
        "${plugin_path}/${repo}.plugin.zsh" \
        "${plugin_path}/${repo}.zsh"; do
        [[ -f "$s" ]] && {
            [[ -n "$ZPLUGIN_DEBUG" ]] && echo "Loaded plugin: ${plugin_path}"
            source "$s"
            return 0
        }
    done
    s=("$plugin_path"/*.plugin.zsh(N))
    [[ -z "$s" ]] && s=("$plugin_path"/*.zsh(N))
    if [[ -n "$s" ]]; then
        [[ -n "$ZPLUGIN_DEBUG" ]] && echo "Loaded plugin: ${plugin_path}"
        source "$s"
    else
        echo "WARNING: no plugin script in $plugin_path" >&2
    fi
}

_zplugin_update() {
    local specs=("$@")
    [[ ${#specs} -eq 0 ]] && specs=("${plugins[@]}")

    local spec parsed
    for spec in "${specs[@]}"; do
        if [[ "$spec" == local:* ]]; then
            echo "Skipping local plugin: ${ZPLUGINDIR}/${spec#local:}"
            continue
        fi
        parsed=$(git-url-parse "$spec") || continue
        eval "$parsed"
        local plugin_path="${ZPLUGINDIR}/${namespace}/${repo}"
        if [[ -d "$plugin_path/.git" ]]; then
            echo "Updating ${namespace}/${repo}..."
            git -C "$plugin_path" pull --ff-only
        fi
    done
}

plugins=(
    "zdharma-continuum/fast-syntax-highlighting"
    "zsh-users/zsh-autosuggestions"
    "zsh-users/zsh-history-substring-search"
    "git@code.8labs.io:cjames/taegis-zsh.git"
)

# DISABLED PLUGINS
# "jeffreytse/zsh-vi-mode")
# 
for plugin in "${plugins[@]}"; do
    _zplugin_load "$plugin"
done
