#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
RANDOM_NUMBER=$((RANDOM % 1000 + 1))
NUMBER_OF_GUESS=0

MAIN_GAME() {
  echo -e "\nEnter your username:"
  read USERNAME

  USER_FOUND=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
  if [[ -z $USER_FOUND ]]; then
    INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
    echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
    USER_FOUND=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
  else
    GAME_INFO=$($PSQL "SELECT COUNT(*), MIN(best_game) FROM games WHERE user_id=$USER_FOUND")
    IFS='|' read GAME_COUNT BEST_GAME <<< "$(echo $GAME_INFO)"
    echo -e "\nWelcome back, $USERNAME! You have played $GAME_COUNT games, and your best game took $BEST_GAME guesses."
  fi
  GUESS_FUNC "$USER_FOUND"
}

GUESS_FUNC() {
  ((NUMBER_OF_GUESS++))
  if [[ $2 ]]; then
    echo $2
  else
    echo -e "\nGuess the secret number between 1 and 1000:"
  fi

  read GUESS_NUMBER

  if [[ ! "$GUESS_NUMBER" =~ ^[0-9]+$ ]]; then
    GUESS_FUNC $1 "That is not an integer, guess again:"
    return
  fi

  if [[ $GUESS_NUMBER < $RANDOM_NUMBER ]]; then
    GUESS_FUNC $1 "It's higher than that, guess again:"
    return
  fi

  if [[ $GUESS_NUMBER > $RANDOM_NUMBER ]]; then
    GUESS_FUNC $1 "It's lower than that, guess again:"
    return
  fi

  if [[ $GUESS_NUMBER == $RANDOM_NUMBER ]]; then
    INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(best_game, user_id) VALUES($NUMBER_OF_GUESS, $1)")
    echo -e "\nYou guessed it in $NUMBER_OF_GUESS tries. The secret number was $RANDOM_NUMBER. Nice job!"
  fi
}

MAIN_GAME
