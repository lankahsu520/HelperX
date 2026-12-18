#!/bin/bash

clear

# Terminal size
COLS=$(tput cols 2>/dev/null || echo 80)
LINES=$(tput lines 2>/dev/null || echo 24)

# Dynamic bar width
WIDTH=$((COLS - 16))

#(( WIDTH > 80 )) && WIDTH=80
(( WIDTH > COLS - 8 )) && WIDTH=$((COLS - 8))
(( WIDTH < 10 )) && WIDTH=10

# Center alignment
CENTER=$(( (COLS - WIDTH - 2) / 2 ))
(( CENTER < 0 )) && CENTER=0

RESET='\033[0m'
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
GRAY='\033[1;30m'
WHITE='\033[1;37m'

center_text()
{
    local text="$1"
    local len=${#text}
    local spaces=$(( (COLS - len) / 2 ))

    (( spaces < 0 )) && spaces=0
    printf "%${spaces}s%b\n" "" "$text"
}

draw_bar()
{
    local percent=$1
    local filled=$((percent * WIDTH / 100))
    local empty=$((WIDTH - filled))
    local color=$GREEN

    if (( percent <= 20 )); then
        color=$RED
    elif (( percent <= 50 )); then
        color=$YELLOW
    fi

    local pad
    printf -v pad '%*s' "$CENTER" ''

    echo

    # Top face
    printf "%s${GRAY}╱${RESET}" "$pad"
    for ((i=0; i<WIDTH; i++)); do
        if (( i < filled )); then
            printf "${CYAN}▀${RESET}"
        else
            printf "${GRAY}▀${RESET}"
        fi
    done
    printf "${GRAY}╲${RESET}\n"

    # Front face
    printf "%s${GRAY}▌${RESET}" "$pad"

    for ((i=0; i<filled; i++)); do
        printf "${color}█${RESET}"
    done

    for ((i=0; i<empty; i++)); do
        printf "${GRAY}░${RESET}"
    done

    printf "${GRAY}▐${RESET}\n"

    # Bottom face
    printf "%s${GRAY}╲" "$pad"
    for ((i=0; i<WIDTH; i++)); do
        printf "▄"
    done
    printf "╱${RESET}\n"

    echo
    center_text "${WHITE}${percent}%${RESET}"
}

# Header
echo
center_text "${CYAN}========================================${RESET}"
center_text "${WHITE}PS4 DUALSHOCK BATTERY${RESET}"
center_text "${CYAN}========================================${RESET}"

# Battery information
for capacity in /sys/class/power_supply/*/capacity; do
    [ -f "$capacity" ] || continue

    name=$(basename "$(dirname "$capacity")")
    level=$(cat "$capacity")

    center_text "${WHITE}Controller: ${name}${RESET}"
    draw_bar "$level"
done

echo
center_text "${CYAN}========================================${RESET}"
center_text "${WHITE}Press any key to exit (5 seconds timeout)...${RESET}"
center_text "${CYAN}========================================${RESET}"

#sleep 5
read -t 5 -n 1 key

clear


