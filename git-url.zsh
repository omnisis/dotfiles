function git-url-parse() {
  local url="${1:?usage: git-url-parse <url>}"
  local scheme=https host namespace repo

  case "$url" in
    git@*:*)
      host="${url#git@}"
      host="${host%%:*}"
      local path="${url#*:}"
      repo="${path##*/}"
      repo="${repo%.git}"
      namespace="${path%/*}"
      namespace="${namespace#/}"
      scheme=ssh
      ;;
    ssh://*)
      local stripped="${url#ssh://}"
      host="${stripped%%/*}"
      local path="${stripped#*/}"
      repo="${path##*/}"
      repo="${repo%.git}"
      namespace="${path%/*}"
      namespace="${namespace#/}"
      scheme=ssh
      ;;
    https://*|http://*)
      scheme="${url%%://*}"
      local stripped="${url#*://}"
      host="${stripped%%/*}"
      local path="${stripped#*/}"
      path="${path%.git}"
      path="${path%/}"
      repo="${path##*/}"
      namespace="${path%/*}"
      ;;
    */*)
      host=github.com
      local path="${url%.git}"
      path="${path%/}"
      repo="${path##*/}"
      namespace="${path%/*}"
      ;;
    *)
      echo "git-url-parse: unrecognised format: $url" >&2
      return 1
      ;;
  esac
  echo "scheme='${scheme}' host='${host}' namespace='${namespace}' repo='${repo}'"
}
