#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guessing_game -t --no-align -c"

echo -n "Enter your username: "
read USERNAME_INPUT

CHECK_PLAYER_RECORD=$($PSQL "SELECT * FROM player_record WHERE LOWER(username)=LOWER('$USERNAME_INPUT')")
echo "$CHECK_PLAYER_RECORD" | while IFS='|' read ID USERNAME
do
  if [[ -z $CHECK_PLAYER_RECORD ]]
  then
    INSERT_PLAYER_RECORD=$($PSQL "INSERT INTO player_record (username) VALUES ('$USERNAME_INPUT')")
    echo "Welcome, $USERNAME_INPUT! It looks like this is your first time here."
  else
    GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM game_record g JOIN player_record p USING(player_id) WHERE p.player_id=$ID")
    BEST_GAME=$($PSQL "SELECT MIN(guess_count) FROM game_record g JOIN player_record p USING(player_id) WHERE p.player_id=$ID")
    if [[ -z $BEST_GAME ]]
    then
      BEST_GAME=0
    fi
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  fi
done


RANDOM_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=1

echo -n "Guess the secret number between 1 and 1000: "
read GUESS_INPUT

while [[ $GUESS_INPUT -ne $RANDOM_NUMBER ]]
do

  if [[ ! $GUESS_INPUT =~ ^[0-9]+$ ]]
  then 
    echo "That is not an integer, guess again: "
    read GUESS_INPUT
  fi

  if [[ $GUESS_INPUT -lt $RANDOM_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
    read GUESS_INPUT
    (( GUESS_COUNT++ ))
  fi

  if [[ $GUESS_INPUT -gt $RANDOM_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
    read GUESS_INPUT
    (( GUESS_COUNT++ ))
  fi
done

CHECK_PLAYER_RECORD=$($PSQL "SELECT * FROM player_record WHERE LOWER(username)=LOWER('$USERNAME_INPUT')")
echo "$CHECK_PLAYER_RECORD" | while IFS='|' read ID USERNAME
do
  INSERT_GAME_RECORD=$($PSQL "INSERT INTO game_record (player_id, guess_count) VALUES ($ID, $GUESS_COUNT)")
done

echo "You guessed it in $GUESS_COUNT tries. The secret number was $RANDOM_NUMBER. Nice job!"