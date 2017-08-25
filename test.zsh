#!/usr/bin/env zsh

alphabet=()
for chr in {0..127}; do
    alphabet+=(${"$(printf "\\$(( [##8] $chr )) ")"% })
done

typeset strings=()
for length in {0..1}; do
    typeset indices=()
    if (( $length )); then
        for i in {1..$length}; do
            indices+=(1)
        done
    fi
    break=
    while [[ -z $break ]]; do
        string=
        if (( $length )); then
            for i in {1..$length}; do
                string="$string$alphabet[$indices[$i]]"
            done
        fi
        strings+=($string)
        if (( $length )); then
            for i in {1..$length}; do
                if (( $indices[$i] == ${#alphabet[@]} )); then
                    indices[$i]=0
                else
                    (( indices[$i] += 1))
                    break
                fi
                if (( $i == $length )); then
                    break=true
                fi
            done
        else
            break=true
        fi
    done
done

typeset successes=()
typeset failures=()

function check {
    local output
    if ! output=$(./test-case.zsh $@ 2>&1) ||
            echo -E $output | grep -qv '^assert: '; then
        echo -E "==== FAIL: ${(q)1} -> ${(q)2}"
        echo -E $output
        failures+=("${(q)1} -> ${(q)2}")
    else
        successes+=("${(q)1} -> ${(q)2}")
    fi
}

for string in $strings; do
    check $string $string
done

echo "========================================"
echo "Summary of failures:"
for failure in $failures; do
    echo -E "    $failure"
done
echo "========================================"
echo "Ran ${#strings[@]} test cases"
echo "Successes: ${#successes[@]}"
echo "Failures: ${#failures[@]}"
