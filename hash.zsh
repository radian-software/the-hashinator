#!/usr/bin/env zsh

# Get the value for a given key from an associative array. Write it
# with no trailing newline to stdout. If the key is not present, write
# nothing.
#
# Arguments:
#   $1 = name of associative array variable to use
#   $2 = key whose value is being retrieved
function hash_get {
    echo -n ${${(P)1}[$2]}
}

# Check whether a given key is in an associative array. Return zero
# iff key is present.
#
# Arguments:
#   $1 = name of associative array variable to use
#   $2 = key whose presence is being checked
function hash_check {
    eval "[[ -v $1[\$2] ]]"
}

# Add a key-value pair to an associative array, overwriting any
# existing value with that key.
#
# Arguments:
#   $1 = name of associative array variable to use
#   $2 = key whose value is being set
#   $3 = value to set
function hash_put {
    typeset -g "$1[$2]=$3"
}

# Remove a key-value pair from an associative array if it exists.
#
# Arguments:
#   $1 = name of associative array variable to use
#   $2 = key whose value is being removed
function hash_remove {
    unset "$1[$2]"
}
