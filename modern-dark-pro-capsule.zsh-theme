# ------------------------------------------------------------------------------
# Modern Dark Pro - Capsule Oh My Zsh Theme
# A fork of Modern Dark Pro featuring capsule/pill-shaped status segments.
# Inspired by modern developer terminal aesthetics.
# Repository: https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh
# ------------------------------------------------------------------------------

# Ensure prompt variable expansion works in standalone pure Zsh (outside Oh My Zsh)
setopt prompt_subst

# Color Palette Configurator
# Detects truecolor support and falls back to standard 256-color codes if not supported.
if [[ "${COLORTERM}" == "truecolor" || "${COLORTERM}" == "24bit" ]]; then
  # TrueColor 24-bit Hex Colors
  if [[ "${MODERN_DARK_PRO_VARIANT}" == "monokai" ]]; then
    COLOR_CONNECTOR="#75715e"   # Gray
    COLOR_PATH="#66d9ef"        # Blue
    COLOR_GIT_BRANCH="#a6e22e"  # Green/Sage to match capsule aesthetic
    COLOR_SUCCESS="#a6e22e"     # Green
    COLOR_WARNING="#e6db74"     # Yellow
    COLOR_ERROR="#f92672"       # Red
    COLOR_EXEC_TIME="#ae81ff"   # Purple
    COLOR_TEXT="#f8f8f2"        # Foreground
  else
    COLOR_CONNECTOR="#555555"   # Border/Connector Gray
    COLOR_PATH="#64b5f6"        # Blue
    COLOR_GIT_BRANCH="#81c784"  # Sage green matching the screenshot
    COLOR_SUCCESS="#81c784"     # Green
    COLOR_WARNING="#ffb74d"     # Orange/Yellow
    COLOR_ERROR="#e57373"       # Red
    COLOR_EXEC_TIME="#ba68c8"   # Purple
    COLOR_TEXT="#e0e0e0"        # Foreground
  fi
else
  # Fallback to standard 256-color codes (widely supported on all terminals)
  if [[ "${MODERN_DARK_PRO_VARIANT}" == "monokai" ]]; then
    COLOR_CONNECTOR="101"
    COLOR_PATH="81"
    COLOR_GIT_BRANCH="148"
    COLOR_SUCCESS="148"
    COLOR_WARNING="185"
    COLOR_ERROR="197"
    COLOR_EXEC_TIME="141"
    COLOR_TEXT="255"
  else
    COLOR_CONNECTOR="240"
    COLOR_PATH="75"
    COLOR_GIT_BRANCH="114"
    COLOR_SUCCESS="114"
    COLOR_WARNING="215"
    COLOR_ERROR="167"
    COLOR_EXEC_TIME="176"
    COLOR_TEXT="254"
  fi
fi

# Custom variant: per-item 0-255 overrides from MODERN_DARK_PRO_COLOR_<ITEM>.
# Missing or invalid values keep the night defaults set above.
if [[ "${MODERN_DARK_PRO_VARIANT}" == "custom" ]]; then
  for _mdp_item in CONNECTOR PATH GIT_BRANCH SUCCESS WARNING ERROR EXEC_TIME TEXT; do
    _mdp_var="MODERN_DARK_PRO_COLOR_${_mdp_item}"
    _mdp_val="${(P)_mdp_var}"
    if [[ "${_mdp_val}" == <0-255> ]]; then
      typeset -g "COLOR_${_mdp_item}=${_mdp_val}"
    fi
  done
  unset _mdp_item _mdp_var _mdp_val
fi

# Configuration Variables with defaults
MODERN_DARK_PRO_CHAR="${MODERN_DARK_PRO_CHAR:-❯}"
MODERN_DARK_PRO_SHOW_EXEC_TIME="${MODERN_DARK_PRO_SHOW_EXEC_TIME:-true}"
MODERN_DARK_PRO_EXEC_TIME_MIN="${MODERN_DARK_PRO_EXEC_TIME_MIN:-2}"
MODERN_DARK_PRO_NERD_FONTS="${MODERN_DARK_PRO_NERD_FONTS:-true}" # Default to true for capsule theme
MODERN_DARK_PRO_PATH_STYLE="${MODERN_DARK_PRO_PATH_STYLE:-limit}"
MODERN_DARK_PRO_PATH_DEPTH="${MODERN_DARK_PRO_PATH_DEPTH:-3}"
MODERN_DARK_PRO_PILL_STYLE="${MODERN_DARK_PRO_PILL_STYLE:-bracket}" # bracket, round, or none
MODERN_DARK_PRO_PILL_COLOR_STYLE="${MODERN_DARK_PRO_PILL_COLOR_STYLE:-solid}" # solid or dark (applies to round style)
MODERN_DARK_PRO_PROMPT_LAYOUT="${MODERN_DARK_PRO_PROMPT_LAYOUT:-two-line}" # single, two-line, or classic
MODERN_DARK_PRO_SHOW_CLOCK="${MODERN_DARK_PRO_SHOW_CLOCK:-true}"
MODERN_DARK_PRO_CLOCK_POSITION="${MODERN_DARK_PRO_CLOCK_POSITION:-top}"
MODERN_DARK_PRO_BORDER_COLOR="${MODERN_DARK_PRO_BORDER_COLOR:-${COLOR_CONNECTOR}}"
MODERN_DARK_PRO_CLICKABLE_PATH="${MODERN_DARK_PRO_CLICKABLE_PATH:-true}"
MODERN_DARK_PRO_CLICKABLE_GIT="${MODERN_DARK_PRO_CLICKABLE_GIT:-true}"


# Enable terminal colors for BSD ls (macOS) and GNU ls (Linux)
export CLICOLOR=1
if [[ "${MODERN_DARK_PRO_VARIANT}" == "monokai" ]]; then
  export LSCOLORS="exfxcxdxbxegedabagacad"  # Monokai BSD colors
  export LS_COLORS="di=36:ln=35:so=32:pi=33:ex=32:bd=34:cd=34:ow=36" # Monokai GNU colors
else
  export LSCOLORS="exfxcxdxbxegedabagacad"  # Night BSD colors
  export LS_COLORS="di=34:ln=35:so=32:pi=33:ex=32:bd=34:cd=34:ow=34" # Night GNU colors
fi

# Autocomplete list-colors configuration matching the theme
zmodload zsh/complist 2>/dev/null
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}

# Symbol configurations based on Nerd Fonts toggle
if [[ "${MODERN_DARK_PRO_NERD_FONTS}" == "true" ]]; then
  # Developer / Nerd Fonts Icons
  MODERN_DARK_PRO_DIR_SYMBOL="${MODERN_DARK_PRO_DIR_SYMBOL:-}"         # Folder outline
  MODERN_DARK_PRO_GIT_SYMBOL="${MODERN_DARK_PRO_GIT_SYMBOL:-}"         # Git Branch icon
  MODERN_DARK_PRO_CHANGES_SYMBOL="${MODERN_DARK_PRO_CHANGES_SYMBOL:-}" # File/Doc icon
  MODERN_DARK_PRO_TIME_SYMBOL="${MODERN_DARK_PRO_TIME_SYMBOL:-}"       # Clock
  MODERN_DARK_PRO_AHEAD_SYMBOL="${MODERN_DARK_PRO_AHEAD_SYMBOL:-}"
  MODERN_DARK_PRO_BEHIND_SYMBOL="${MODERN_DARK_PRO_BEHIND_SYMBOL:-}"
  MODERN_DARK_PRO_LOCK_SYMBOL="${MODERN_DARK_PRO_LOCK_SYMBOL:-}"       # Lock
  MODERN_DARK_PRO_SSH_SYMBOL="${MODERN_DARK_PRO_SSH_SYMBOL:-}"         # Server/SSH
  MODERN_DARK_PRO_JOBS_SYMBOL="${MODERN_DARK_PRO_JOBS_SYMBOL:-}"        # Gear
  MODERN_DARK_PRO_PYTHON_SYMBOL="${MODERN_DARK_PRO_PYTHON_SYMBOL:-}"   # Python
  MODERN_DARK_PRO_NODE_SYMBOL="${MODERN_DARK_PRO_NODE_SYMBOL:-}"        # Node.js
  MODERN_DARK_PRO_GO_SYMBOL="${MODERN_DARK_PRO_GO_SYMBOL:-}"          # Go
  MODERN_DARK_PRO_RUST_SYMBOL="${MODERN_DARK_PRO_RUST_SYMBOL:-}"        # Rust
  MODERN_DARK_PRO_TF_SYMBOL="${MODERN_DARK_PRO_TF_SYMBOL:-󱁢}"          # Terraform
  MODERN_DARK_PRO_K8S_SYMBOL="${MODERN_DARK_PRO_K8S_SYMBOL:-☸}"        # Kubernetes
  MODERN_DARK_PRO_AWS_SYMBOL="${MODERN_DARK_PRO_AWS_SYMBOL:-}"        # AWS
else
  # Standard Unicode Fallback
  MODERN_DARK_PRO_DIR_SYMBOL="${MODERN_DARK_PRO_DIR_SYMBOL:-📁}"
  MODERN_DARK_PRO_GIT_SYMBOL="${MODERN_DARK_PRO_GIT_SYMBOL:-⌥}"
  MODERN_DARK_PRO_CHANGES_SYMBOL="${MODERN_DARK_PRO_CHANGES_SYMBOL:-📄}"
  MODERN_DARK_PRO_TIME_SYMBOL="${MODERN_DARK_PRO_TIME_SYMBOL:-🕒}"
  MODERN_DARK_PRO_AHEAD_SYMBOL="${MODERN_DARK_PRO_AHEAD_SYMBOL:-⇡}"
  MODERN_DARK_PRO_BEHIND_SYMBOL="${MODERN_DARK_PRO_BEHIND_SYMBOL:-⇣}"
  MODERN_DARK_PRO_LOCK_SYMBOL="${MODERN_DARK_PRO_LOCK_SYMBOL:-🔒}"
  MODERN_DARK_PRO_SSH_SYMBOL="${MODERN_DARK_PRO_SSH_SYMBOL:-ssh}"
  MODERN_DARK_PRO_JOBS_SYMBOL="${MODERN_DARK_PRO_JOBS_SYMBOL:-⚙}"
  MODERN_DARK_PRO_PYTHON_SYMBOL="${MODERN_DARK_PRO_PYTHON_SYMBOL:-py}"
  MODERN_DARK_PRO_NODE_SYMBOL="${MODERN_DARK_PRO_NODE_SYMBOL:-node}"
  MODERN_DARK_PRO_GO_SYMBOL="${MODERN_DARK_PRO_GO_SYMBOL:-go}"
  MODERN_DARK_PRO_RUST_SYMBOL="${MODERN_DARK_PRO_RUST_SYMBOL:-rust}"
  MODERN_DARK_PRO_TF_SYMBOL="${MODERN_DARK_PRO_TF_SYMBOL:-tf}"
  MODERN_DARK_PRO_K8S_SYMBOL="${MODERN_DARK_PRO_K8S_SYMBOL:-k8s}"
  MODERN_DARK_PRO_AWS_SYMBOL="${MODERN_DARK_PRO_AWS_SYMBOL:-aws}"
fi

# Renders a segment inside a capsule/pill (assigns output to REPLY for zero-subshell speed)
# Arguments:
#   $1: Foreground color of the content
#   $2: Icon/Symbol
#   $3: Text content
#   $4: Optional background color (for solid style)
# Text color for a solid capsule whose background is <fg>. Sets REPLY.
# Numeric xterm codes get light text on dark backgrounds and near-black text on bright ones
# (integer luma < 120). Hex backgrounds and a user-set MODERN_DARK_PRO_PILL_TEXT_COLOR keep the
# fixed default. Codes 0-15 assume the standard xterm palette (terminal themes may differ).
typeset -ga _MODERN_DARK_PRO_XTERM_R=(0 205 0 205 0 205 0 229 127 255 0 255 92 255 0 255)
typeset -ga _MODERN_DARK_PRO_XTERM_G=(0 0 205 205 0 0 205 229 127 0 255 255 92 0 255 255)
typeset -ga _MODERN_DARK_PRO_XTERM_B=(0 0 0 0 238 205 205 229 127 0 0 0 255 255 255 255)
function _modern_dark_pro_text_on() {
  REPLY="${MODERN_DARK_PRO_PILL_TEXT_COLOR:-#111111}"
  if [[ -n "${MODERN_DARK_PRO_PILL_TEXT_COLOR}" || "$1" != <0-255> ]]; then
    return
  fi
  local -i n=$(( 10#$1 )) r g b i
  if (( n < 16 )); then
    r=${_MODERN_DARK_PRO_XTERM_R[n+1]}; g=${_MODERN_DARK_PRO_XTERM_G[n+1]}; b=${_MODERN_DARK_PRO_XTERM_B[n+1]}
  elif (( n < 232 )); then
    i=$(( n - 16 ))
    r=$(( i / 36 )); g=$(( (i / 6) % 6 )); b=$(( i % 6 ))
    (( r )) && r=$(( 55 + 40 * r )); (( g )) && g=$(( 55 + 40 * g )); (( b )) && b=$(( 55 + 40 * b ))
  else
    r=$(( 8 + 10 * (n - 232) )); g=$r; b=$r
  fi
  if (( (299 * r + 587 * g + 114 * b) / 1000 < 120 )); then
    REPLY="#f8f8f2"
  fi
}

function _modern_dark_pro_make_pill() {
  local fg="$1"
  local symbol="$2"
  local content="$3"
  local bg="${4:-}"
  
  REPLY=""
  if [[ -z "${content}" ]]; then
    return
  fi

  local style="${MODERN_DARK_PRO_PILL_STYLE:-bracket}"
  
  if [[ "${style}" == "round" ]]; then
    local color_style="${MODERN_DARK_PRO_PILL_COLOR_STYLE:-solid}"
    local pill_bg
    local pill_fg
    local final_content="${content}"
    
    if [[ "${color_style}" == "solid" ]]; then
      # Solid colored pill with dark text
      pill_bg="${fg}"
      _modern_dark_pro_text_on "${fg}"
      pill_fg="${REPLY}"
      
      # Strip embedded colors so text is uniformly dark and readable
      setopt local_options extendedglob
      final_content="${content//\%F\{[^\}]##\}/}"
      final_content="${final_content//\%f/}"
    else
      # Dark gray pill with colored text
      pill_bg="${bg:-#282828}"
      pill_fg="${fg}"
    fi
    
    local inner=""
    if [[ -n "${symbol}" ]]; then
      inner="%F{${pill_fg}}${symbol} ${final_content}%f"
    else
      inner="%F{${pill_fg}}${final_content}%f"
    fi
    
    REPLY="%F{${pill_bg}}%K{${pill_bg}} ${inner} %k%F{${pill_bg}}%f"
  elif [[ "${style}" == "bracket" ]]; then
    # Bracket outline pill matching screenshot style
    local inner=""
    if [[ -n "${symbol}" ]]; then
      inner="%F{${fg}}${symbol} ${content}%f"
    else
      inner="%F{${fg}}${content}%f"
    fi
    REPLY="%F{${MODERN_DARK_PRO_BORDER_COLOR}}[ %f${inner} %F{${MODERN_DARK_PRO_BORDER_COLOR}}]%f"
  else
    # Simple text (no container)
    local inner=""
    if [[ -n "${symbol}" ]]; then
      inner="%F{${fg}}${symbol} ${content}%f"
    else
      inner="%F{${fg}}${content}%f"
    fi
    REPLY=" ${inner}"
  fi
}

# Dynamic Git Status Caching Variables
_MODERN_DARK_PRO_GIT_BRANCH=""
_MODERN_DARK_PRO_GIT_RAW_BRANCH=""
_MODERN_DARK_PRO_GIT_AHEAD=0
_MODERN_DARK_PRO_GIT_BEHIND=0
_MODERN_DARK_PRO_GIT_FILES=0
_MODERN_DARK_PRO_GIT_INSERTIONS=0
_MODERN_DARK_PRO_GIT_DELETIONS=0
_MODERN_DARK_PRO_GIT_UNTRACKED=0

# Updates git cache in precmd to keep the prompt blazingly fast
function _modern_dark_pro_update_git() {
  setopt local_options no_bash_rematch no_ksh_arrays

  # Fast pure-Zsh check for .git in PWD or any ancestor (zero forks outside Git repos)
  if [[ -z "${GIT_DIR}" ]]; then
    local check_dir="${PWD}" found_git=0
    while true; do
      if [[ -e "${check_dir}/.git" ]]; then
        found_git=1
        break
      fi
      [[ "${check_dir}" == "/" || -z "${check_dir}" ]] && break
      check_dir="${check_dir:h}"
    done
    if (( ! found_git )); then
      _MODERN_DARK_PRO_GIT_BRANCH=""
      _MODERN_DARK_PRO_GIT_RAW_BRANCH=""
      return
    fi
  fi

  # Single rev-parse call checks work-tree status and resolves git dir
  local rev_info git_dir in_work_tree
  rev_info=$(git rev-parse --is-inside-work-tree --git-dir 2>/dev/null)
  in_work_tree="${rev_info%%$'\n'*}"
  if [[ "${in_work_tree}" != "true" ]]; then
    _MODERN_DARK_PRO_GIT_BRANCH=""
    _MODERN_DARK_PRO_GIT_RAW_BRANCH=""
    return
  fi
  git_dir="${rev_info#*$'\n'}"

  # Cache remote URL for speed (only recomputed on directory change)
  if [[ "${PWD}" != "${_MODERN_DARK_PRO_LAST_GIT_PWD}" ]]; then
    _MODERN_DARK_PRO_LAST_GIT_PWD="${PWD}"
    _MODERN_DARK_PRO_CACHED_GIT_REMOTE=""
    local remote_url
    remote_url=$(git config --get remote.origin.url 2>/dev/null)
    if [[ -z "${remote_url}" ]]; then
      local remotes_out first_remote
      remotes_out=$(git remote -v 2>/dev/null)
      first_remote="${remotes_out%%$'\n'*}"
      remote_url="${${=first_remote}[2]}"
    fi
    if [[ -n "${remote_url}" ]]; then
      # Convert remote URL to web URL
      remote_url="${remote_url%.git}"
      if [[ "${remote_url}" =~ "^(git@|ssh://git@)([^:/]+)[:/](.+)$" ]]; then
        local host="${match[2]}"
        local repo_path="${match[3]}"
        remote_url="https://${host}/${repo_path}"
      fi
      _MODERN_DARK_PRO_CACHED_GIT_REMOTE="${remote_url}"
    fi
  fi

  # Single git status call for branch header, ahead/behind, and file counts
  local git_status_out branch_line
  git_status_out=$(git status --porcelain -b 2>/dev/null)
  branch_line="${git_status_out%%$'\n'*}"

  # Parse branch name safely (handles slashes, dots like release/v1.1.0, and initial commits)
  local ref=""
  if [[ "${branch_line}" == "## "* ]]; then
    ref="${branch_line#\#\# }"
    ref="${ref#No commits yet on }"
    ref="${ref#Initial commit on }"
    ref="${ref%%...*}"
    ref="${ref%% \[*}"
  fi

  if [[ -z "${ref}" || "${ref}" == "HEAD" || "${ref}" == "HEAD (no branch)" ]]; then
    ref=$(git rev-parse --short HEAD 2>/dev/null)
  fi

  _MODERN_DARK_PRO_GIT_RAW_BRANCH="${ref}"

  # Check active Git operations (Rebase, Merge, Cherry-Pick, Bisect, Revert)
  if [[ -n "${git_dir}" ]]; then
    if [[ -d "${git_dir}/rebase-merge" ]]; then
      local step="" total=""
      [[ -f "${git_dir}/rebase-merge/msgnum" ]] && step=$(< "${git_dir}/rebase-merge/msgnum")
      [[ -f "${git_dir}/rebase-merge/end" ]] && total=$(< "${git_dir}/rebase-merge/end")
      if [[ -n "${step}" && -n "${total}" ]]; then
        ref+=" | REBASING ${step}/${total}"
      else
        ref+=" | REBASING"
      fi
    elif [[ -d "${git_dir}/rebase-apply" ]]; then
      ref+=" | REBASING"
    elif [[ -f "${git_dir}/MERGE_HEAD" ]]; then
      ref+=" | MERGING"
    elif [[ -f "${git_dir}/CHERRY_PICK_HEAD" ]]; then
      ref+=" | CHERRY-PICKING"
    elif [[ -f "${git_dir}/BISECT_LOG" ]]; then
      ref+=" | BISECTING"
    elif [[ -f "${git_dir}/REVERT_HEAD" ]]; then
      ref+=" | REVERTING"
    fi
  fi
  _MODERN_DARK_PRO_GIT_BRANCH="${ref}"

  # Parse ahead/behind status
  _MODERN_DARK_PRO_GIT_AHEAD=0
  _MODERN_DARK_PRO_GIT_BEHIND=0
  if [[ "${branch_line}" =~ 'ahead ([0-9]+)' ]]; then
    _MODERN_DARK_PRO_GIT_AHEAD="${match[1]}"
  fi
  if [[ "${branch_line}" =~ 'behind ([0-9]+)' ]]; then
    _MODERN_DARK_PRO_GIT_BEHIND="${match[1]}"
  fi

  # Parse git diff shortstat (falls back to --cached on initial repo with no HEAD yet)
  _MODERN_DARK_PRO_GIT_FILES=0
  _MODERN_DARK_PRO_GIT_INSERTIONS=0
  _MODERN_DARK_PRO_GIT_DELETIONS=0

  local diff_stat
  diff_stat=$(git diff HEAD --shortstat 2>/dev/null || git diff --cached --shortstat 2>/dev/null)
  if [[ -n "${diff_stat}" ]]; then
    if [[ "${diff_stat}" =~ '([0-9]+) file' ]]; then
      _MODERN_DARK_PRO_GIT_FILES="${match[1]}"
    fi
    if [[ "${diff_stat}" =~ '([0-9]+) insertion' ]]; then
      _MODERN_DARK_PRO_GIT_INSERTIONS="${match[1]}"
    fi
    if [[ "${diff_stat}" =~ '([0-9]+) deletion' ]]; then
      _MODERN_DARK_PRO_GIT_DELETIONS="${match[1]}"
    fi
  fi

  # Count untracked and tracked-changed files natively in Zsh from the same git status output
  _MODERN_DARK_PRO_GIT_UNTRACKED=0
  if [[ -n "${git_status_out}" ]]; then
    local -a status_lines untracked_lines tracked_lines
    status_lines=( ${(f)git_status_out} )
    untracked_lines=( ${(M)status_lines:#\?\?*} )
    _MODERN_DARK_PRO_GIT_UNTRACKED=${#untracked_lines}
    # Catch staged/renamed/empty modified tracked files even if diff shortstat is 0
    tracked_lines=( ${${status_lines:#\#\#*}:#\?\?*} )
    if (( ${#tracked_lines} > _MODERN_DARK_PRO_GIT_FILES )); then
      _MODERN_DARK_PRO_GIT_FILES=${#tracked_lines}
    fi
  fi
}

# Individual Capsule Generators

function _modern_dark_pro_path_capsule() {
  local path_val="${_MODERN_DARK_PRO_PATH_VAL}"
  local lock=""
  if [[ ! -w . ]]; then
    lock=" %F{${COLOR_ERROR}}${MODERN_DARK_PRO_LOCK_SYMBOL}%f"
  fi
  
  local path_block="${path_val}${lock}"
  if [[ -n "${_MODERN_DARK_PRO_PATH_URL}" ]]; then
    local esc=$'\e'
    path_block="%{${esc}]8;;${_MODERN_DARK_PRO_PATH_URL}${esc}\\%}${path_block}%{${esc}]8;;${esc}\\%}"
  fi

  _modern_dark_pro_make_pill "${COLOR_PATH}" "${MODERN_DARK_PRO_DIR_SYMBOL}" "${path_block}"
}

function _modern_dark_pro_git_branch_capsule() {
  if [[ -z "${_MODERN_DARK_PRO_GIT_BRANCH}" ]]; then
    return
  fi

  local branch_info="${_MODERN_DARK_PRO_GIT_BRANCH}"
  local safe_branch="${branch_info//\%/%%}"
  local ahead_str=""
  local behind_str=""
  
  if [[ ${_MODERN_DARK_PRO_GIT_AHEAD} -gt 0 ]]; then
    ahead_str=" %F{${COLOR_SUCCESS}}${MODERN_DARK_PRO_AHEAD_SYMBOL}${_MODERN_DARK_PRO_GIT_AHEAD}%f"
  fi
  if [[ ${_MODERN_DARK_PRO_GIT_BEHIND} -gt 0 ]]; then
    behind_str=" %F{${COLOR_ERROR}}${MODERN_DARK_PRO_BEHIND_SYMBOL}${_MODERN_DARK_PRO_GIT_BEHIND}%f"
  fi
  
  local content="${safe_branch}${ahead_str}${behind_str}"
  
  local git_url=""
  if [[ "${MODERN_DARK_PRO_CLICKABLE_GIT}" == "true" && -n "${_MODERN_DARK_PRO_CACHED_GIT_REMOTE}" && -z "${SSH_CONNECTION}" && -z "${SSH_CLIENT}" && -z "${SSH_TTY}" ]]; then
    _modern_dark_pro_urlencode "${_MODERN_DARK_PRO_GIT_RAW_BRANCH:-${branch_info}}"
    local escaped_ref="${REPLY//\%/%%}"
    if [[ "${_MODERN_DARK_PRO_CACHED_GIT_REMOTE}" == *"bitbucket"* ]]; then
      git_url="${_MODERN_DARK_PRO_CACHED_GIT_REMOTE}/src/${escaped_ref}"
    else
      git_url="${_MODERN_DARK_PRO_CACHED_GIT_REMOTE}/tree/${escaped_ref}"
    fi
  fi

  if [[ -n "${git_url}" ]]; then
    local esc=$'\e'
    content="%{${esc}]8;;${git_url}${esc}\\%}${content}%{${esc}]8;;${esc}\\%}"
  fi

  _modern_dark_pro_make_pill "${COLOR_GIT_BRANCH}" "${MODERN_DARK_PRO_GIT_SYMBOL}" "${content}"
}

function _modern_dark_pro_git_changes_capsule() {
  if [[ -z "${_MODERN_DARK_PRO_GIT_BRANCH}" ]]; then
    return
  fi

  local total_files=$(( _MODERN_DARK_PRO_GIT_FILES + _MODERN_DARK_PRO_GIT_UNTRACKED ))

  if [[ ${total_files} -eq 0 && ${_MODERN_DARK_PRO_GIT_INSERTIONS} -eq 0 && ${_MODERN_DARK_PRO_GIT_DELETIONS} -eq 0 ]]; then
    return
  fi

  # E.g. "5 • +97 -1" or "2 • +1 ?1"
  local content="${total_files}"
  
  if [[ ${_MODERN_DARK_PRO_GIT_INSERTIONS} -gt 0 || ${_MODERN_DARK_PRO_GIT_DELETIONS} -gt 0 ]]; then
    content+=" %F{#666666}•%f"
  fi
  
  if [[ ${_MODERN_DARK_PRO_GIT_INSERTIONS} -gt 0 ]]; then
    content+=" %F{${COLOR_SUCCESS}}+${_MODERN_DARK_PRO_GIT_INSERTIONS}%f"
  fi
  
  if [[ ${_MODERN_DARK_PRO_GIT_DELETIONS} -gt 0 ]]; then
    content+=" %F{${COLOR_ERROR}}-${_MODERN_DARK_PRO_GIT_DELETIONS}%f"
  fi

  if [[ ${_MODERN_DARK_PRO_GIT_UNTRACKED} -gt 0 ]]; then
    content+=" %F{${COLOR_WARNING}}?${_MODERN_DARK_PRO_GIT_UNTRACKED}%f"
  fi

  _modern_dark_pro_make_pill "${COLOR_TEXT}" "${MODERN_DARK_PRO_CHANGES_SYMBOL}" "${content}"
}

function _modern_dark_pro_ssh_capsule() {
  if [[ -n "${SSH_CONNECTION}" || -n "${SSH_CLIENT}" || -n "${SSH_TTY}" ]]; then
    _modern_dark_pro_make_pill "${COLOR_WARNING}" "${MODERN_DARK_PRO_SSH_SYMBOL}" "%n@%m"
  fi
}

function _modern_dark_pro_venv_capsule() {
  local env_name=""
  if [[ -n "${VIRTUAL_ENV}" ]]; then
    env_name="${VIRTUAL_ENV:t}"
  elif [[ -n "${CONDA_DEFAULT_ENV}" ]]; then
    env_name="${CONDA_DEFAULT_ENV}"
  fi
  
  if [[ -n "${env_name}" ]]; then
    _modern_dark_pro_make_pill "#e6db74" "${MODERN_DARK_PRO_PYTHON_SYMBOL}" "${env_name}"
  fi
}

function _modern_dark_pro_node_capsule() {
  if [[ -n "${_MODERN_DARK_PRO_CACHED_NODE}" ]]; then
    _modern_dark_pro_make_pill "#81c784" "${MODERN_DARK_PRO_NODE_SYMBOL}" "${_MODERN_DARK_PRO_CACHED_NODE}"
  fi
}

function _modern_dark_pro_go_capsule() {
  if [[ -n "${_MODERN_DARK_PRO_CACHED_GO}" ]]; then
    _modern_dark_pro_make_pill "#4dd0e1" "${MODERN_DARK_PRO_GO_SYMBOL}" "${_MODERN_DARK_PRO_CACHED_GO}"
  fi
}

function _modern_dark_pro_rust_capsule() {
  if [[ -n "${_MODERN_DARK_PRO_CACHED_RUST}" ]]; then
    _modern_dark_pro_make_pill "#e57373" "${MODERN_DARK_PRO_RUST_SYMBOL}" "${_MODERN_DARK_PRO_CACHED_RUST}"
  fi
}

function _modern_dark_pro_tf_capsule() {
  if [[ -n "${_MODERN_DARK_PRO_CACHED_TF}" ]]; then
    _modern_dark_pro_make_pill "#ba68c8" "${MODERN_DARK_PRO_TF_SYMBOL}" "${_MODERN_DARK_PRO_CACHED_TF}"
  fi
}

function _modern_dark_pro_k8s_capsule() {
  local config_file="${KUBECONFIG:-$HOME/.kube/config}"
  if [[ -r "${config_file}" ]]; then
    local line ctx=""
    while IFS= read -r line; do
      if [[ "${line}" == "current-context:"* ]]; then
        ctx="${line#current-context:}"
        ctx="${ctx#"${ctx%%[![:space:]]*}"}"
        ctx="${ctx%"${ctx##*[![:space:]]}"}"
        ctx="${ctx%\"}" ; ctx="${ctx#\"}"
        ctx="${ctx%\'}" ; ctx="${ctx#\'}"
        break
      fi
    done < "${config_file}"
    if [[ -n "${ctx}" ]]; then
      _modern_dark_pro_make_pill "#64b5f6" "${MODERN_DARK_PRO_K8S_SYMBOL}" "${ctx}"
    fi
  fi
}

function _modern_dark_pro_aws_capsule() {
  if [[ -n "${AWS_PROFILE}" ]]; then
    local region="${AWS_DEFAULT_REGION:-${AWS_REGION}}"
    local display="${AWS_PROFILE}"
    [[ -n "${region}" ]] && display+="@${region}"
    _modern_dark_pro_make_pill "#ffb74d" "${MODERN_DARK_PRO_AWS_SYMBOL}" "${display}"
  fi
}

function _modern_dark_pro_jobs_capsule() {
  if [[ ${#jobstates} -gt 0 ]]; then
    _modern_dark_pro_make_pill "#ffb74d" "${MODERN_DARK_PRO_JOBS_SYMBOL}" "${#jobstates}"
  fi
}

function _modern_dark_pro_elapsed_capsule() {
  if [[ -n "${_MODERN_DARK_PRO_ELAPSED_TIME_VAL}" ]]; then
    _modern_dark_pro_make_pill "${COLOR_EXEC_TIME}" "${MODERN_DARK_PRO_TIME_SYMBOL}" "${_MODERN_DARK_PRO_ELAPSED_TIME_VAL}"
  fi
}

# Formats directory path based on MODERN_DARK_PRO_PATH_STYLE configuration (sets REPLY, zero subshells)
function _modern_dark_pro_path() {
  local style="${MODERN_DARK_PRO_PATH_STYLE:-limit}"
  local depth="${MODERN_DARK_PRO_PATH_DEPTH:-3}"
  
  if [[ "${style}" == "shrink" ]]; then
    local path_str="%~"
    # Expand %~ first to resolve standard Zsh prompt mapping
    path_str="${(%%)path_str}"
    
    local -a parts
    parts=(${(s:/:)path_str})
    local len=${#parts}
    
    # If path is just / or ~, return it directly
    if [[ ${len} -le 1 ]]; then
      REPLY="${path_str//\%/%%}"
      return
    fi
    
    local -a shrunk_parts
    for ((i=1; i<len; i++)); do
      local part="${parts[i]}"
      if [[ "${part}" == "~" ]]; then
        shrunk_parts+=("~")
      elif [[ "${part}" == "."* ]]; then
        shrunk_parts+=("${part:0:2}")
      else
        shrunk_parts+=("${part:0:1}")
      fi
    done
    shrunk_parts+=("${parts[len]}")
    
    local result="${(j:/:)shrunk_parts}"
    if [[ "${path_str:0:1}" == "/" && "${result:0:1}" != "/" ]]; then
      result="/${result}"
    fi
    REPLY="${result//\%/%%}"
  elif [[ "${style}" == "limit" ]]; then
    REPLY="%${depth}~"
  else
    REPLY="%~"
  fi
}

# URL encodes a string using pure Zsh parameter expansion (blazingly fast)
# Assigns the result to the REPLY variable to avoid command substitution overhead
function _modern_dark_pro_urlencode() {
  setopt localoptions extendedglob
  local input="${1}"
  REPLY="${input//(#b)([^a-zA-Z0-9._\-\/])/%${(l:2::0:)$(([##16]#match))}}"
}


# Runtimes caching variables to keep prompt blazingly fast
_MODERN_DARK_PRO_LAST_PWD=""
_MODERN_DARK_PRO_LAST_PATH=""
_MODERN_DARK_PRO_CACHED_NODE=""
_MODERN_DARK_PRO_CACHED_GO=""
_MODERN_DARK_PRO_CACHED_RUST=""
_MODERN_DARK_PRO_CACHED_TF=""
_MODERN_DARK_PRO_PATH_URL=""
_MODERN_DARK_PRO_LAST_GIT_PWD=""
_MODERN_DARK_PRO_CACHED_GIT_REMOTE=""


# Updates runtimes versions only if PWD or PATH has changed (highly optimized)
function _modern_dark_pro_update_runtimes() {
  if [[ "${PWD}" == "${_MODERN_DARK_PRO_LAST_PWD}" && "${PATH}" == "${_MODERN_DARK_PRO_LAST_PATH}" ]]; then
    return
  fi
  _MODERN_DARK_PRO_LAST_PWD="${PWD}"
  _MODERN_DARK_PRO_LAST_PATH="${PATH}"

  # 1. Node.js
  _MODERN_DARK_PRO_CACHED_NODE=""
  if [[ -f package.json || -d node_modules ]]; then
    if (( $+commands[node] )); then
      _MODERN_DARK_PRO_CACHED_NODE=$(node -v 2>/dev/null)
    fi
  fi

  # 2. Go
  _MODERN_DARK_PRO_CACHED_GO=""
  local -a go_files
  go_files=( *.go(N) )
  if [[ -f go.mod ]] || (( ${#go_files} > 0 )); then
    if (( $+commands[go] )); then
      _MODERN_DARK_PRO_CACHED_GO=$(go env GOVERSION 2>/dev/null)
    fi
  fi

  # 3. Rust
  _MODERN_DARK_PRO_CACHED_RUST=""
  if [[ -f Cargo.toml ]]; then
    if (( $+commands[rustc] )); then
      local rust_v=$(rustc -V 2>/dev/null)
      _MODERN_DARK_PRO_CACHED_RUST="v${rust_v#*rustc }"
      _MODERN_DARK_PRO_CACHED_RUST="${_MODERN_DARK_PRO_CACHED_RUST%% *}"
    fi
  fi

  # 4. Terraform
  _MODERN_DARK_PRO_CACHED_TF=""
  local -a tf_files
  tf_files=( *.tf(N) )
  if [[ -r .terraform/environment ]]; then
    _MODERN_DARK_PRO_CACHED_TF=$(< .terraform/environment)
  elif (( ${#tf_files} > 0 )); then
    _MODERN_DARK_PRO_CACHED_TF="default"
  fi
}

# Execution Time Measurement Hooks
function _modern_dark_pro_preexec() {
  if [[ "${MODERN_DARK_PRO_SHOW_EXEC_TIME}" == "true" ]]; then
    zmodload zsh/datetime
    _MODERN_DARK_PRO_START_TIME=$EPOCHREALTIME
  fi
}

function _modern_dark_pro_precmd() {
  local exit_code=$?
  
  # Calculate execution time
  local elapsed
  if [[ -n "${_MODERN_DARK_PRO_START_TIME}" ]]; then
    zmodload zsh/datetime
    local end_time=$EPOCHREALTIME
    (( elapsed = end_time - _MODERN_DARK_PRO_START_TIME ))
    unset _MODERN_DARK_PRO_START_TIME
    
    if (( elapsed >= MODERN_DARK_PRO_EXEC_TIME_MIN )); then
      if (( elapsed >= 60.0 )); then
        local -i mins
        local secs
        (( mins = elapsed / 60 ))
        (( secs = elapsed - mins * 60 ))
        printf -v _MODERN_DARK_PRO_ELAPSED_TIME_VAL "%dm %.2fs" "${mins}" "${secs}"
      else
        printf -v _MODERN_DARK_PRO_ELAPSED_TIME_VAL "%.1fs" "${elapsed}"
      fi
    else
      _MODERN_DARK_PRO_ELAPSED_TIME_VAL=""
    fi
  else
    _MODERN_DARK_PRO_ELAPSED_TIME_VAL=""
  fi

  # Dynamic prompt character coloring based on success/failure & root privilege check
  local char="${MODERN_DARK_PRO_CHAR}"
  if [[ ${EUID} -eq 0 ]]; then
    char="#"
    _MODERN_DARK_PRO_PROMPT_CHAR="%F{${COLOR_ERROR}}${char}%f"
  elif [[ $exit_code -eq 0 ]]; then
    _MODERN_DARK_PRO_PROMPT_CHAR="%F{${COLOR_SUCCESS}}${char}%f"
  else
    _MODERN_DARK_PRO_PROMPT_CHAR="%F{${COLOR_ERROR}}${char}%f"
  fi

  # Precompute dynamic prompt sections (zero subshell overhead for path & rendering)
  _modern_dark_pro_update_git
  _modern_dark_pro_update_runtimes
  local REPLY=""
  _modern_dark_pro_path
  _MODERN_DARK_PRO_PATH_VAL="${REPLY}"
  
  # Generate OSC 8 URL for clickable path if enabled and not SSH session
  _MODERN_DARK_PRO_PATH_URL=""
  if [[ "${MODERN_DARK_PRO_CLICKABLE_PATH}" == "true" && -z "${SSH_CONNECTION}" && -z "${SSH_CLIENT}" && -z "${SSH_TTY}" ]]; then
    REPLY=""
    _modern_dark_pro_urlencode "${PWD}"
    local escaped_url="${REPLY//\%/%%}"
    _MODERN_DARK_PRO_PATH_URL="file://${escaped_url}"
  fi
  
  # Precompute prompt line and update PROMPT/RPROMPT without $(...) command substitution
  _modern_dark_pro_setup_prompt
}

# Renders all active capsules in a space-separated sequence into REPLY (zero subshells)
function _modern_dark_pro_prompt_line() {
  local -a capsules
  local segment=""
  
  REPLY=""; _modern_dark_pro_ssh_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_path_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_git_branch_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_git_changes_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_venv_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_node_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_go_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_rust_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_tf_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_k8s_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_aws_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_jobs_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  REPLY=""; _modern_dark_pro_elapsed_capsule; [[ -n "${REPLY}" ]] && capsules+=("${REPLY}")
  
  # Join with a single space
  REPLY="${(j: :)capsules}"
}

# Helper to compute exact dynamic padding for first line into REPLY (zero subshells)
function _modern_dark_pro_compute_first_line_padding() {
  local left="$1"
  
  if [[ "${MODERN_DARK_PRO_CLOCK_POSITION}" == "rprompt" ]]; then
    REPLY="${left}"
    return
  fi

  local expanded_left="${(%%)left}"
  
  # Strip OSC 8 hyperlinks and ANSI color escape sequences for exact visual width calculation
  setopt local_options extended_glob no_bash_rematch
  local clean_left="${expanded_left}"
  clean_left="${clean_left//$'\x1b'\]8;;[^$'\x1b']#$'\x1b'\\/}"
  clean_left="${clean_left//$'\x1b'\[[0-9;]##[a-zA-Z]/}"
  local left_width=${(m)#clean_left}
  
  # Prepare the right-aligned clock block
  local right="%F{${COLOR_CONNECTOR}}${MODERN_DARK_PRO_TIME_SYMBOL} %D{%H:%M:%S}%f"
  local expanded_right="${(%%)right}"
  local clean_right="${expanded_right//$'\x1b'\[[0-9;]##[a-zA-Z]/}"
  local right_width=${(m)#clean_right}
  
  # Use Zsh native COLUMNS directly (zero stty/tput subshells)
  local -i cols=${COLUMNS:-80}
  (( cols <= 0 )) && cols=80

  # Calculate required padding width using built-in printf -v
  local -i pad_width=$(( cols - left_width - right_width ))
  local padding=" "
  if (( pad_width > 1 )); then
    printf -v padding '%*s' "${pad_width}" ''
  fi
  
  REPLY="${left}${padding}${right}"
}

# Renders the first line of the prompt for "classic" layout into REPLY
function _modern_dark_pro_first_line() {
  _modern_dark_pro_prompt_line
  local left="%F{${COLOR_CONNECTOR}}┌─%f ${REPLY}"
  _modern_dark_pro_compute_first_line_padding "${left}"
}

# Renders the first line for "two-line" layout into REPLY
function _modern_dark_pro_first_line_two_line() {
  _modern_dark_pro_prompt_line
  local left="${REPLY}"
  
  if [[ "${MODERN_DARK_PRO_SHOW_CLOCK}" != "true" ]]; then
    REPLY="${left}"
    return
  fi
  
  _modern_dark_pro_compute_first_line_padding "${left}"
}

# Sets up prompt and right prompt based on layout configuration (zero $(...) in PROMPT)
function _modern_dark_pro_setup_prompt() {
  local layout="${MODERN_DARK_PRO_PROMPT_LAYOUT:-two-line}"
  local REPLY=""
  
  if [[ "${layout}" == "classic" ]]; then
    _modern_dark_pro_first_line
    _MODERN_DARK_PRO_TOP_LINE="${REPLY}"
    PROMPT='${_MODERN_DARK_PRO_TOP_LINE}'$'\n''%F{${COLOR_CONNECTOR}}└─%f ${_MODERN_DARK_PRO_PROMPT_CHAR} '
    if [[ "${MODERN_DARK_PRO_CLOCK_POSITION}" == "rprompt" ]]; then
      RPROMPT='%F{${COLOR_CONNECTOR}}${MODERN_DARK_PRO_TIME_SYMBOL} %D{%H:%M:%S}%f'
    else
      RPROMPT=''
    fi
  elif [[ "${layout}" == "two-line" ]]; then
    _modern_dark_pro_first_line_two_line
    _MODERN_DARK_PRO_TOP_LINE="${REPLY}"
    PROMPT='${_MODERN_DARK_PRO_TOP_LINE}'$'\n''${_MODERN_DARK_PRO_PROMPT_CHAR} '
    if [[ "${MODERN_DARK_PRO_CLOCK_POSITION}" == "rprompt" ]]; then
      RPROMPT='%F{${COLOR_CONNECTOR}}${MODERN_DARK_PRO_TIME_SYMBOL} %D{%H:%M:%S}%f'
    else
      RPROMPT=''
    fi
  else # single line layout
    _modern_dark_pro_prompt_line
    _MODERN_DARK_PRO_TOP_LINE="${REPLY}"
    PROMPT='${_MODERN_DARK_PRO_TOP_LINE} ${_MODERN_DARK_PRO_PROMPT_CHAR} '
    if [[ "${MODERN_DARK_PRO_SHOW_CLOCK}" == "true" ]]; then
      RPROMPT='%F{#666666}${MODERN_DARK_PRO_TIME_SYMBOL} %D{%H:%M:%S}%f'
    else
      RPROMPT=''
    fi
  fi
}

# Zsh Hooks registration
autoload -Uz add-zsh-hook
add-zsh-hook preexec _modern_dark_pro_preexec
add-zsh-hook precmd _modern_dark_pro_precmd

# Initial prompt setup
_modern_dark_pro_setup_prompt
