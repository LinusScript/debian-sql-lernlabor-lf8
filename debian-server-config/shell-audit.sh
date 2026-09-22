# shellcheck shell=bash
# Systemweites Audit interaktiver Bash-Befehle.
# Sicherheitsausnahme: Befehle mit einem fuehrenden Leerzeichen werden nicht
# protokolliert. Das ist fuer Passwoerter, Tokens und andere Geheimnisse gedacht.

if [[ -n ${BASH_VERSION:-} && $- == *i* ]]; then
    if [[ ${__SHELL_AUDIT_LOADED:-} == 1 ]]; then
        return 0
    fi
    __SHELL_AUDIT_LOADED=1

    export HISTCONTROL=ignoredups:ignorespace
    export HISTSIZE=50000
    export HISTFILESIZE=100000
    shopt -s histappend

    __shell_audit_last_history_number=""
    __shell_audit_seed="$(HISTTIMEFORMAT='' history 1 2>/dev/null)"
    if [[ $__shell_audit_seed =~ ^[[:space:]]*([0-9]+) ]]; then
        __shell_audit_last_history_number=${BASH_REMATCH[1]}
    fi
    unset __shell_audit_seed

    __shell_audit_prompt() {
        local previous_status=$?
        local history_line history_number command_text tty_name

        history_line="$(HISTTIMEFORMAT='' history 1 2>/dev/null)"
        if [[ $history_line =~ ^[[:space:]]*([0-9]+)[[:space:]]+(.*)$ ]]; then
            history_number=${BASH_REMATCH[1]}
            command_text=${BASH_REMATCH[2]}
            if [[ $history_number != "$__shell_audit_last_history_number" ]]; then
                command_text=${command_text//$'\n'/\\n}
                tty_name=$(tty 2>/dev/null) || tty_name=none
                logger -p local6.notice -t shell-audit -- \
                    "user=$(id -un) uid=$(id -u) tty=$tty_name cwd=$(printf '%q' "$PWD") rc=$previous_status cmd=$(printf '%q' "$command_text") ssh=${SSH_CONNECTION:-local}"
                builtin history -a
                __shell_audit_last_history_number=$history_number
            fi
        fi
        return "$previous_status"
    }

    case ";${PROMPT_COMMAND:-};" in
        *';__shell_audit_prompt;'*) ;;
        ';;') PROMPT_COMMAND='__shell_audit_prompt' ;;
        *) PROMPT_COMMAND="__shell_audit_prompt;${PROMPT_COMMAND}" ;;
    esac
fi
