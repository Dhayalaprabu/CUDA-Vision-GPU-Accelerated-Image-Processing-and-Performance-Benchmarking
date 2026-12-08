#!/bin/bash

set -e
set -o pipefail

mkdir -p results

echo "Checking GPU..."
nvidia-smi

echo "Generating dataset..."
python3 generate_dataset.py --count 500 --size 512

echo "Compiling CUDA Vision..."
make build

echo "Executing CUDA Vision..."
./cuda_vision \
    --input data/input \
    --output results \
    --mode all \
    --device both \
    2>&1 | tee results/execution_log.txt

echo "Generating performance graphs..."
python3 plot_results.py

echo "Execution completed."
