#!/usr/bin/env bash

# Guessing Game: guess how many regular files are in this directory.

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

file_count=$(count_files)

printf "How many files are in the current directory? "

while true; do
    read -r guess

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        printf "Please enter a valid non-negative number: "
        continue
    fi

    if (( guess < file_count )); then
        printf "Too low. Try again: "
    elif (( guess > file_count )); then
        printf "Too high. Try again: "
    else
        printf "Congratulations! You guessed correctly.\n"
        break
    fi

done
