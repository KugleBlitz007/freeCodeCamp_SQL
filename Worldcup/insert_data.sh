#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

$PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY CASCADE";

: '
teams_array=()

{ read; while IFS=',' read -r year round winner opponent winner_goals opponent_goals
do
    if [[ ! " ${teams_array[*]} " =~ " ${winner} " ]]; then
        teams+=("$winner")
    fi

    if [[ ! " ${teams_array[*]} " =~ " ${opponent} " ]]; then
        teams+=("$opponent")
    fi
done;} < games.csv




{ read; while IFS=',' read -r year round winner opponent winner_goals opponent_goals
do
    echo "Year: $year | Match: $winner vs $opponent | Score: $winner_goals-$opponent_goals"
done;} < games.csv

{ read; while IFS=',' read -r year round winner opponent winner_goals opponent_goals
do
    $PSQL "INSERT INTO teams (name) VALUES ('$winner');"
    $PSQL "INSERT INTO teams (name) VALUES ('$opponent');"
done;} < games.csv
echo ${teams[*]}
'

# Insert teams
while IFS=',' read -r year round winner opponent winner_goals opponent_goals
do
  if [[ $year != "year" ]]
  then
    winner_exists=$($PSQL "SELECT name FROM teams WHERE name='$winner'")

    if [[ ! $winner_exists ]]
    then
      $PSQL "INSERT INTO teams(name) VALUES('$winner')"
    fi


    opponent_exists=$($PSQL "SELECT name FROM teams WHERE name='$opponent'")

    if [[ ! $opponent_exists ]]
    then
      $PSQL "INSERT INTO teams(name) VALUES('$opponent')"
    fi
  fi

done < games.csv


# Insert games
while IFS=',' read -r year round winner opponent winner_goals opponent_goals
do
  if [[ $year != "year" ]]
  then

    winner_id=$($PSQL "SELECT team_id FROM teams WHERE name='$winner'")

    opponent_id=$($PSQL "SELECT team_id FROM teams WHERE name='$opponent'")


    $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
    VALUES($year, '$round', $winner_id, $opponent_id, $winner_goals, $opponent_goals)"

  fi

done < games.csv