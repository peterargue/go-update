#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT="${SCRIPT_DIR}/update-go-version.sh"

RC_FILE="${HOME}/.$(basename $SHELL)rc"
if [ ! -f "${RC_FILE}" ]; then
    echo "RC file not found"
    exit 1
fi

if grep -q "${SCRIPT}" "${RC_FILE}"; then
    echo "Update script already installed in ${RC_FILE}"
    exit 0
fi

echo "" >> ${RC_FILE}
echo "# Update the go binary if a newer version is available" >> ${RC_FILE}
echo "[ -f ${SCRIPT} ] && ${SCRIPT}" >> ${RC_FILE}
echo "Go update script installed in ${RC_FILE}"
