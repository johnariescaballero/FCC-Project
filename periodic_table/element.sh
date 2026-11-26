#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"
INPUT=$1

if [[ -z $INPUT ]]
then
  echo "Please provide an element as an argument."
  exit
fi

if [[ $INPUT =~ ^[0-9]+$ ]]
then 
  ELEMENT_INFO=$($PSQL "SELECT atomic_number, symbol, name, t.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE atomic_number=$INPUT")
else 
  ELEMENT_INFO=$($PSQL "SELECT atomic_number, symbol, name, t.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE symbol='$INPUT' OR name='$INPUT'")
fi

if [[ -z $ELEMENT_INFO ]]
then
  echo "I could not find that element in the database."
  exit
fi

echo "$ELEMENT_INFO" | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE MASS MELTING_POINT BOILING_POINT
do
  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
done