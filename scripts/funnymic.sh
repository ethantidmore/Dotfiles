#!/bin/bash

MIC="63"

while true; do
    wpctl set-mute $MIC 0
    wpctl set-volume -l 2.0 $MIC 6.0
    sleep 0.05
done
