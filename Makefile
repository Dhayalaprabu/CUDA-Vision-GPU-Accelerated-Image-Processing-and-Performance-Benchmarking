NVCC = nvcc
TARGET = cuda_vision
SRC = main.cu

CXXFLAGS = -std=c++17 -O2
OPENCV_FLAGS = $(shell pkg-config --cflags --libs opencv4)

.PHONY: all build clean

all: build

build:
	$(NVCC) $(SRC) $(CXXFLAGS) $(OPENCV_FLAGS) -o $(TARGET)

clean:
	rm -f $(TARGET)
