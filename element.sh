#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
else
  if [[ "$1" =~ ^[0-9]+$ ]]; then
    ELEMENT_FOUND=$($PSQL "SELECT * FROM elements JOIN properties USING(atomic_number) WHERE atomic_number=$1")
  else
    ELEMENT_FOUND=$($PSQL "SELECT * FROM elements JOIN properties USING(atomic_number) WHERE symbol='$1' OR name='$1'")
  fi
  if [[ -z $ELEMENT_FOUND ]]; then
    echo "I could not find that element in the database."
  else
    IFS='|' read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE_ID <<< "$(echo $ELEMENT_FOUND)"
    TYPE=$($PSQL "SELECT type FROM types WHERE type_id=$TYPE_ID")
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  fi
fi