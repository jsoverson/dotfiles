# Equivalent of `brew shellenv`; terminals launch nu directly, so nothing upstream sets these.
$env.HOMEBREW_PREFIX = "/opt/homebrew"
$env.HOMEBREW_CELLAR = "/opt/homebrew/Cellar"
$env.HOMEBREW_REPOSITORY = "/opt/homebrew"

# Equivalent of path_helper, which only runs from /etc/zprofile in a login zsh.
let system_paths = ["/etc/paths" ...(glob /etc/paths.d/*)]
  | each { open --raw $in | lines }
  | flatten
  | where $it != ""
  | path expand --no-symlink
let inherited = $env.PATH | where $it not-in $system_paths
$env.PATH = ["/opt/homebrew/bin" "/opt/homebrew/sbin" ...$inherited ...$system_paths] | uniq
