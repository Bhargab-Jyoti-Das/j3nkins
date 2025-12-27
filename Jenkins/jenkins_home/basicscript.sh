#!/bin/bash

FIRST_NAME=$1
LAST_NAME=$2
SHOW=$3


if [ "$SHOW" = "yes" ]; then
    echo "Hello $FIRST_NAME $LAST_NAME."
else 
    echo " If you want to see the name than please select yes under SHOW Choice"
fi