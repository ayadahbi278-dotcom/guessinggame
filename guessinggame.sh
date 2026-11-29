
#!/bin/bash

# Function to count files in the current directory

count_files() {
    local count=0
    shopt -s nullglob dotglob

    for file in *
    do
        if [[ -f "$file" ]]
        then
            count=$((count + 1))
        fi
    done

    echo "$count"
}

# Get the correct number of files
correct_number=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Keep asking until the answer is correct
while true
do
    read -p "Enter your guess: " guess

    # Check if the input is a valid number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid positive number."
    elif [ "$guess" -lt "$correct_number" ]
    then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct_number" ]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the correct number!"
        break
    fi
done

echo "Thank you for playing!"
