#!/bin/bash
OUTDIR=/home/biqu/printer_data/config/shaper_graphs
mkdir -p "$OUTDIR"

LATEST_X=$(ls -t /tmp/calibration_data_x_*.csv 2>/dev/null | head -n 1)
LATEST_Y=$(ls -t /tmp/calibration_data_y_*.csv 2>/dev/null | head -n 1)

if [ -n "$LATEST_X" ]; then
    ~/klipper/scripts/calibrate_shaper.py "$LATEST_X" -o "$OUTDIR/shaper_x_$(date +%Y%m%d_%H%M).png"
fi

if [ -n "$LATEST_Y" ]; then
    ~/klipper/scripts/calibrate_shaper.py "$LATEST_Y" -o "$OUTDIR/shaper_y_$(date +%Y%m%d_%H%M).png"
fi
