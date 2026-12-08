# CUDA Vision

## GPU-Accelerated Batch Image Processing and Performance Benchmarking

**Developer:** Dhayalaprabu S

## Project Overview

CUDA Vision is a CUDA-based image processing project designed to explore GPU parallel computing and compare CPU and GPU performance on large-scale image processing workloads.

## Planned Features

- Batch processing of 500 images
- Grayscale conversion
- Gaussian blur
- Sobel edge detection
- Image sharpening
- CPU and GPU performance comparison
- Output correctness verification
- CSV performance reporting
- Command-line interface

## Technologies

NVIDIA CUDA, C++17, OpenCV, Python, Makefile, and Bash.

## Prerequisites

- CUDA-compatible NVIDIA GPU and NVIDIA CUDA Toolkit
- C++17 compiler
- OpenCV development libraries and pkg-config
- Python 3 with the packages in requirements.txt
- GNU Make and Bash

## Planned Build Instructions

These commands describe the intended workflow once the CUDA and Python source files have been implemented.

```bash
make build
python3 generate_dataset.py --count 500 --size 512
./cuda_vision --input data/input --output results --mode all --device both
```

## Performance Evaluation

Speedup = CPU execution time / GPU execution time.

Actual benchmark results will be added after successful GPU execution.

## Learning Objectives

- CUDA kernel programming
- GPU memory management
- Two-dimensional thread indexing
- Parallel image processing
- Performance benchmarking
- CPU and GPU architecture differences

## Project Status

Under development. Initial build and execution templates are included.

| Pending file | Intended purpose |
| --- | --- |
| main.cu | CUDA kernels, CPU reference, CLI, verification and benchmarking |
| generate_dataset.py | Generate 500 input images |
| plot_results.py | Plot measured benchmark data |
| results/execution_log.txt | Capture program output |
| results/performance.csv | Report measured CPU and GPU timing |
| results/benchmark.png | Visualize measured performance |
| results/verification.txt | Report CPU and GPU output comparisons |
| samples/original.png | Show the input used for the example |
| samples/grayscale.png | Show grayscale conversion |
| samples/gaussian_blur.png | Show Gaussian blur |
| samples/sobel.png | Show Sobel edge detection |
| samples/sharpened.png | Show sharpening |

The capstone presentation video is also pending.

## Author

Dhayalaprabu S  
B.Tech Artificial Intelligence and Data Science

## Acknowledgements

Developed as part of the CUDA at Scale specialization capstone project.
