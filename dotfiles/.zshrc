# -------------------------------------------------------------------
# Node / NVM
# -------------------------------------------------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# -------------------------------------------------------------------
# AWS SSO helpers
# -------------------------------------------------------------------
# Usage:
#   awsuse dev
#   awsuse prod-admin
awsuse() {
  local profile="$1"
  if [[ -z "$profile" ]]; then
    echo "Usage: awsuse <profile>"
    return 2
  fi
  aws sso login --profile "$profile" && export AWS_PROFILE="$profile"
}

# -------------------------------------------------------------------
# Git helpers
# -------------------------------------------------------------------
# Basics
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gb='git branch'
alias gbd='git branch -d'
alias gl='git log --oneline --decorate --graph -20'
alias gd='git diff'
alias gds='git diff --staged'
alias gundo='git reset --soft HEAD~1'

# Commit
gc() { git commit -m "$*"; }          # usage: gc "message"
alias gca='git commit --amend --no-edit'

# Push / upstream
alias gp='git push'
alias gpf='git push --force-with-lease'

# push + set upstream sur la branche courante
gpu() {
  local b
  b="$(git rev-parse --abbrev-ref HEAD 2>/dev/null)" || return 1
  git push -u origin "$b"
}

# pull --rebase
alias gpr='git pull --rebase'

# Open repo URL in browser
alias gopen='open $(git remote get-url origin | sed "s/\.git$//")'

# -------------------------------------------------------------------
# Terraform helpers 
# -------------------------------------------------------------------
# fmt / validate
alias tff='terraform fmt -recursive'
alias tfv='terraform validate'

# console
alias tfc='terraform console'

# Helper that builds a list of args based on input files
# Usage :
#   tfi env/dev.tfbackend
#   tfi env/dev.tfbackend env/dev.tfvars
#   tfp env/dev.tfbackend env/dev.tfvars
#   tfpo env/dev.tfbackend env/dev.tfvars
#   tfap env/dev.tfbackend env/dev.tfvars
_tf_args_from_files() {
  local backend="" tfvars=() extra=()
  for a in "$@"; do
    case "$a" in
      *.tfbackend) backend="$a" ;;
      *.tfvars) tfvars+=("$a") ;;
      *) extra+=("$a") ;;
    esac
  done

  local out=()
  [[ -n "$backend" ]] && out+=("-backend-config=$backend")
  for v in "${tfvars[@]}"; do out+=("-var-file=$v"); done
  out+=("${extra[@]}")
  print -r -- "${out[@]}"
}

# init (no args => init)
tfi() {
  local args; args=($(_tf_args_from_files "$@"))
  terraform init "${args[@]}"
}

# init + reconfigure
tfir() {
  local args; args=($(_tf_args_from_files "$@"))
  terraform init -reconfigure "${args[@]}"
}

# init + reconfigure + upgrade
tfiru() {
  local args; args=($(_tf_args_from_files "$@"))
  terraform init -reconfigure -upgrade "${args[@]}"
}

# plan (no args => plan)
tfp() {
  local args; args=($(_tf_args_from_files "$@"))
  terraform plan "${args[@]}"
}

# plan -out=tfplan
tfpo() {
  local args; args=($(_tf_args_from_files "$@"))
  terraform plan -out=tfplan "${args[@]}"
}

# apply (no args => apply)
tfa() {
  local args; args=($(_tf_args_from_files "$@"))
  terraform apply "${args[@]}"
}

# apply from plan file (safe default when you used tfpo)
tfap() {
  terraform apply tfplan
}

