#!/usr/bin/env zsh

source hash.zsh

typeset -A hash=()

echo "assert: hash_check on empty hash should return false"
if hash_check hash $1; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_get on empty hash should return empty"
if [[ $(hash_get hash $1; echo -n " ") != " " ]]; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_remove on empty hash should succeed"
if ! hash_remove hash $1; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_put on empty hash should succeed"
if ! hash_put hash $1 $2; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_check on filled hash should return true"
if ! hash_check hash $1; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_put on filled hash should succeed"
if ! hash_put hash $1 $2; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_get on filled hash should return value"
if [[ $(hash_get hash $1; echo -n " ") != "$2 " ]]; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_remove on filled hash should succeed"
if ! hash_remove hash $1; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_check on emptied hash should return false"
if hash_check hash $1; then
    echo "(failed)"
    exit 1
fi

echo "assert: hash_get on emptied hash should return empty"
if [[ $(hash_get hash $1; echo -n " ") != " " ]]; then
    echo "(failed)"
    exit 1
fi
