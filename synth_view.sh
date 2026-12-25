#!/bin/bash

echo "Starting Yosys synthesis..."

yosys -s synth.ys

if [ $? -eq 0 ]; then
    echo "Synthesis completed successfully!"

    echo "Converting DOT to SVG..."
    dot -Tsvg async_fifo.dot -o async_fifo.svg

    if [ $? -eq 0 ]; then
        echo "Opening SVG in Firefox..."
        firefox "$(realpath async_fifo.svg)" &
    fi
else
    echo "Synthesis failed!"
    exit 1
fi
