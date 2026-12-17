#!/bin/bash
touch activities-list.txt
echo "Welcome to your to do list: please use 'add','rmv','dne','clear','today', 'exit' or 'help' commands to use this program, waiting your input:"
todo()
{
    case "$1" in 
    help) 
    echo "This is your help guide: etc..."
    ;;
    add)
    echo "Adding '$2' to the list..."
    echo "$2" >> activities-list.txt
    ;;
    rmv)
    echo "Removing '$2' from the list..."
    sed -i "/$2/d" activities-list.txt
    ;;
    dne)
    echo "Setting '$2' done..."
    sed -i "s/$2/& ----DONE/" activities-list.txt
    ;;
    today)
    echo "HERE'S WHAT YOU GOTTA DO TODAY:"
    cat activities-list.txt
    ;;
    exit)
    echo "Bye bye...!"
    exit
    ;;
    clear)
    echo "Making a new list..."
    rm activities-list.txt
    touch activities-list.txt
    echo "NEW LIST CREATED"
    ;;
    *)
    echo "Invalid option, read better the first message!!"
    exit
    ;;
    esac
}

while true; do
    read -r -p "> " command argument
    todo "$command" "$argument"
done
#-------------------------ABORTED CODE------------------------#
#   if [ "$1" = "help" ]
#then
#    echo "This is your help guide: etcetc"
#elif [ "$1" = "add" ]
#then
#    echo "Adding '$2' to the list."
#    echo "$2" >> activities-list.txt
#elif [ "$1" = "rmv" ]
#then
#    echo "Removing '$2' from the list."
#    sed -i "/$2/d" activities-list.txt
#elif [ "$1" = "dne" ]
#then
#    echo "Setting '$2' done."
#    sed -i "s/$2/& ----DONE/" activities-list.txt 
#elif [ "$1" = "today" ]
#then
#    echo "HERE'S WHAT YOU GOTTA DO TODAY: "
#    cat activities-list.txt
#elif [ "$1" = "exit" ]
#then
#    exit
#elif [ "$1" = "clear" ]
#then
#    echo "Making a new list!"
#    rm activities-list.txt
#    touch activities-list.txt
#    fi

