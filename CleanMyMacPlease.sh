#!/bin/bash

# Well, it works on my mac, I don't really care if it works with yours

# Only works with sudo
if [[ $(/usr/bin/id -u) -ne 0 ]]; then
    echo "Take your responsabilities and run it as sudo, fuckin retard..."
    exit
fi

# To be honest, I 100% trust StackOverflow cause idfk how it works
user_home=$(dscl . -read "/Users/${SUDO_USER}" NFSHomeDirectory 2>/dev/null | awk '{print $2}')
paths=("$user_home/Library/Caches" "$user_home/Library/Application Support" "$user_home/Library/Logs" "$user_home/Library/Containers" "$user_home/Library/Group Containers")

# Count files with system data (I guess they're just cache files, tbh I don't know lol)
count=0
for p in "${paths[@]}"; do
    echo "Counting files in $p"
    if [[ -d "$p" ]]; then
        sum=$(find "$p" -type f 2>/dev/null | wc -l | tr -d ' ')
        count=$((count + sum))
    else
        echo "  (missing)"
    fi
done
echo "Deleting $count files"

# Anti-retard-question
read -p "Proceed? Y/n:- " choice
if [ "$choice" = "y" ]; then 
    echo "\n" 
elif [ "$choice" = "n" ];then
    echo "Go fuck yourself retard"
    exit
else 
    echo "What? Are you stupid? What the fuck is '$choice'???"
    exit
fi

# Anti-retard-question pt.2
read -p "100% sure? If this script deletes important files will you start crying like a little bitch? Y/n:- " choice
if [ "$choice" = "y" ]; then 
    echo "Either you are a pussy or you didn't read the fuckin question (probably both, dumbass)"
    exit
elif [ "$choice" = "n" ];then
    echo "\n" 
else 
    echo "What the fuck is '$choice'? Do you hate crayons for breakfast?"
    exit
fi

# Debug / pussies variable
mom_raise_no_bitch=true
if [[ "$mom_raise_no_bitch" == "true" ]]; then
    for p in "${paths[@]}"; do
        [[ -d "$p" ]] && find "$p" -mindepth 1 -delete 2>/dev/null
    done
else
    for p in "${paths[@]}"; do
        [[ -d "$p" ]] && find "$p" -mindepth 1 -type f -print 2>/dev/null
    done
fi

# I don't know how to empty the trash, but most importantly I don't care
# Cause 100% I'm retarded and I've deleted important files with this script
echo "Now empty your trash, baby girl :3"
