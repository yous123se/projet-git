count_files() {
    find . -maxdepth 1 -type f | wc -l
}

correct_number=$(count_files)

echo "       GUESSING GAME"
echo "Guess how many files are in this directory."

# Initialize guess
guess=0

while [ "$guess" -ne "$correct_number" ]
do
    read -p "Enter your guess: " guess

    # Check user input
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        guess=0
    elif [ "$guess" -lt "$correct_number" ]; then
        echo "Your guess is too low!"
    elif [ "$guess" -gt "$correct_number" ]; then
        echo "Your guess is too high!"
    fi
done


echo "Congratulations! You guessed correctly!"
