#!/usr/bin/env zsh

set -e
set -o pipefail

source hash.zsh

function check {
    local -A hash

    if hash_check hash $1; then
        echo "Failed initial hash_check for ${(q+)1}"
        return 1
    fi

    if [[ $(hash_get hash $1; echo -n " ") != " " ]]; then
        echo "Failed initial hash_get for ${(q+)1}"
        return 1
    fi

    if ! hash_put hash $1 $2; then
        echo "Failed initial hash_put for ${(q+)1} -> ${(q+)2}"
        return 1
    fi

    if ! hash_check hash $1; then
        echo "Failed hash_check with key present for ${(q+)1}"
        return 1
    fi

    if ! hash_put hash $1 $2; then
        echo "Failed repeated hash_put for ${(q+)1} -> ${(q+)2}"
        return 1
    fi

    if [[ $(hash_get hash $1; echo -n " ") != "$2 " ]]; then
        echo "Failed hash_get for ${(q+)1} -> ${(q+)2}"
        return 1
    fi

    if ! hash_remove hash $1; then
        echo "Failed hash_remove for ${(q+)1}"
        return 1
    fi

    if hash_check hash $1; then
        echo "Failed hash_check with key absent for ${(q+)1}"
        return 1
    fi

    if [[ $(hash_get hash $1; echo -n " ") != " " ]]; then
        echo "Failed hash_get with key absent for ${(q+)1}"
        return 1
    fi
}


check foo bar
