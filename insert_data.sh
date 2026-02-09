#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat games.csv | tail -n +2 | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != year ]]
  then
    RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER'), ('$OPPONENT') ON CONFLICT (name) DO NOTHING")
    WINNER_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    OPPONENT_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    INSERT_RESULT=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR,'$ROUND','$WINNER_RESULT','$OPPONENT_RESULT',$WINNER_GOALS,$OPPONENT_GOALS)")
  fi
done
