#!/bin/bash

echo "Compiling Verilog files..."

iverilog -g2012 -o simulation block_a.v async_fifo.v block_b.v top.v top_tb.v

if [ $? -eq 0 ]; then
    echo "Compilation successful!"
    echo "Running simulation..."

    vvp simulation

    echo "Opening GTKWave..."
    gtkwave top_tb.vcd
else
    echo "Compilation failed!"
    exit 1
fi

