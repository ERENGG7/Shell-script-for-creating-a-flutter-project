#!/bin/zsh

while true; do
    read "PROJECT_NAME?Enter name for your flutter project's folder: "

    if [ -z "$PROJECT_NAME" ]; then
        echo "Error: The project name cannot be empty."
        echo "--------------------------------------------------"
        continue 
    fi

    if [[ ! "$PROJECT_NAME" =~ ^[a-z0-9_]+$ ]]; then
        echo "The name must contain only alphabet symbols and numbers!"
        echo "--------------------------------------------------"
        continue 
    fi

    break
done

echo "Creating flutter project in folder: $PROJECT_NAME..."
flutter create "$PROJECT_NAME"
cd "$PROJECT_NAME"

rm -rf test

echo "Launching simulator"
while true; do
    echo "Choose simulator:"
    echo "1) iOS Simulator (Xcode)"
    echo "2) Android Emulator (Android studio)"
    echo "3) Don't simnulator"

    read "OPTION?Enter option: [1,2]: "

    case $OPTION in
        1)
            echo "Launching iOS Simulator..."
            open -a Simulator
            break 
            ;;
        2)
            echo "Launching Android Emulator..."
            flutter emulators --launch Pixel_10_Pro
            break 
            ;;
        3) break;;
        *)
            echo "Invalid option."
            ;;
    esac
done
