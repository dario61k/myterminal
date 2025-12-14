tc() {
  local hex=${1#"#"}
  local r=${hex:0:2}
  local g=${hex:2:2}
  local b=${hex:4:2}
  printf "%%{\e[38;2;%d;%d;%dm%%}" "0x$r" "0x$g" "0x$b"
}

git_prompt_info() {
  local branch
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || return
  if [[ -n $branch ]]; then
    if [[ -n $(git status --porcelain 2>/dev/null) ]]; then
      echo "$(tc "#f0d000")($branch)%f"
    else
      echo "$(tc "#61afef")($branch)%f"
    fi
  fi
}


PROMPT='%F{1}➜ $(tc "#00ffa6")%~ %F{7}$(git_prompt_info)%f '
RPROMPT='$(git_prompt_status)'

ZSH_THEME_GIT_PROMPT_ADDED="%F{2} ✈"
ZSH_THEME_GIT_PROMPT_MODIFIED="%F{3} ✭"
ZSH_THEME_GIT_PROMPT_DELETED="%F{1} ✗"
ZSH_THEME_GIT_PROMPT_RENAMED="%F{4} ➦"
ZSH_THEME_GIT_PROMPT_UNMERGED="%F{5} ✂"
ZSH_THEME_GIT_PROMPT_UNTRACKED="%F{0} ✱"
