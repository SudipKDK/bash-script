#!/bin/bash
#
<<comment

Syntax:
case EXPRESSION in
    PATTERN1)
        # Commands to execute if EXPRESSION matches PATTERN1
        ;;
    PATTERN2)
        # Commands to execute if EXPRESSION matches PATTERN2
        ;;
    PATTERN3 | PATTERN4)
        # Commands to execute if EXPRESSION matches PATTERN3 OR PATTERN4
        ;;
    *)
        # Commands to execute if EXPRESSION does not match any preceding patterns (default case)
        ;;
esac
comment


while true; do
    echo "----------------------------"
    echo "      Simple Menu"
    echo "1) Show date and time"
    echo "2) Show current directory"
    echo "3) List files"
    echo "4) Exit"
    echo "----------------------------"

    read -p "Enter your choice [1-4]: " choice

    case $choice in
        1)
            echo "Current date and time: $(date)"
            ;;
        2)
            echo "Current directory: $(pwd)"
            ;;
        3)
            echo "Files in current directory:"
            ls -l
            ;;
        4)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid choice! Please enter 1-4."
            ;;
    esac

    echo # blank line for readability
done

