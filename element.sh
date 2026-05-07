#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

PROPERTIES=$($PSQL "SELECT e.atomic_number, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius, e.symbol, e.name FROM elements e JOIN properties p ON e.atomic_number = p.atomic_number JOIN types t ON p.type_id = t.type_id WHERE e.atomic_number::text = '$1' OR e.symbol ILIKE '$1' OR e.name ILIKE '$1'")

if [[ -z $PROPERTIES ]]
then
  echo "I could not find that element in the database."
else
  echo "$PROPERTIES" | while IFS="|" read ATOMIC_N TYPE ATOMIC_M METL_POINT BOIL_POINT SYMBOL NAME
  do
    echo "The element with atomic number $ATOMIC_N is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_M amu. $NAME has a melting point of $METL_POINT celsius and a boiling point of $BOIL_POINT celsius."
  done
fi
# Database cleanup: Removed non-existent element (atomic_number 1000) and type column
# Database cleanup: Removed column (type) from TABLE (properties)
# Periodic Table Database Query Tool - Complete Project
