
# ╭──────────────────────────────────────────╮
# │              CUSTOM PROMPT              │
# ╰──────────────────────────────────────────╯

autoload -Uz vcs_info

# ────────────────────────────────────────────
# Palette
# ────────────────────────────────────────────

CYAN='%F{#5DE4FF}'
VIOLET='%F{#B58CFF}'
PINK='%F{#FF79C6}'
MINT='%F{#7DFFB2}'
AMBER='%F{#FFD166}'
RED='%F{#FF6B7A}'
WHITE='%F{#E8EAF0}'
GRAY='%F{#6E7480}'
RESET='%f'

# ────────────────────────────────────────────
# Git
# ────────────────────────────────────────────

zstyle ':vcs_info:git:*' enable git
zstyle ':vcs_info:git:*' formats '%b'
zstyle ':vcs_info:git:*' actionformats '%b|%a'

# ────────────────────────────────────────────
# Prompt builder
# ────────────────────────────────────────────

prompt_precmd() {
    local exit_code=$?

    vcs_info

    local git_info=""
    if [[ -n "$vcs_info_msg_0_" ]]; then
        git_info="${PINK}─[${vcs_info_msg_0_}"

        if [[ -n "$(git status --porcelain 2>/dev/null)" ]]; then
            git_info+=" ${AMBER}*${PINK}"
        fi

        git_info+="${PINK}]${RESET}"
    fi

    local venv_info=""
    if [[ -n "$VIRTUAL_ENV" ]]; then
        venv_info="${AMBER}─[${VIOLET}${VIRTUAL_ENV:t}${AMBER}]${RESET}"
    fi

    local exit_info=""
    if (( exit_code != 0 )); then
        exit_info="${RED}✘ ${exit_code}${RESET} "
    fi

    PROMPT="${MINT}┌─${CYAN}(%n@%m)${MINT}─[${VIOLET}%~${MINT}]${RESET}${git_info}${venv_info}
${MINT}└─${exit_info}${PINK}❯${RESET} "
}

precmd_functions+=(prompt_precmd)
