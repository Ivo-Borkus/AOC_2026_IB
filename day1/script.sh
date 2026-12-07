#!bin/bash

# This is an attempt to run through the scripts in bash
declare -A temporary

declare -a top_vals
declare -a low_vals

while IFS='' read num; do
    if [ "${#temporary[@]}" -eq 0 ]; then # Array is empty
        temporary[$num]=1
    elif [ "${#temporary[$num]}" -ne 0 ]; then # Recognition
        temporary[$num]=$(( "${temporary[$num]}" + 1 ))
    else 
        temporary[$num]=1 # not recognised, new value
    fi
done < "$1"

IFS=$'\n'
top3=$(sort -r <<<"${temporary[*]}" | head -n 3)
bottom3=$(sort <<<"${temporary[*]}" | head -n 3)

while IFS='' read -r num; do
    for i in $top3; do
        if [ "${temporary[$num]}" == $i ]; then
            top_vals[$num]=$num
        fi
    done
    for i in $bottom3; do
        if [ "${temporary[$num]}" == $i ]; then
            low_vals[$num]=$num
        fi
    done
done < "$1"

mult_top=1
for number in "${!top_vals[@]}"; do
    mult_top=$(( mult_top * "${top_vals[$number]}"))
done
echo "Top value is: " $mult_top

mult_low=1
for number in "${!low_vals[@]}"; do
    mult_low=$(( mult_low * "${low_vals[$number]}"))
done

echo "Bottom value is: " $mult_low

unset top_vals
unset low_vals
unset temporary
unset top3
unset IFS
unset mult