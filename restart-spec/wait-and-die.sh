#!/bin/bash

wait_for_x_seconds=${1:-10}
exit_code=${2:-1}
x=1
while [ $x -le $wait_for_x_seconds ]
do
  sleep 1
  echo "waiting cycle $x of $wait_for_x_seconds"
  x=$(( $x + 1 ))
done

echo "Exiting with exit code: $exit_code"
exit $exit_code
