#!/bin/bash

# Copyright (c) 2026 embed-dsp, All Rights Reserved.
# Author: Gudmundur Bogason <gb@embed-dsp.com>


# ----------------------------------------
# Initialize Virtual Python Environment
# ----------------------------------------
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip list
python3 -m pip install --upgrade pip


# ----------------------------------------
# Install Tensorflow
# ----------------------------------------
# NOTE: NVIDIA GeForce RTX 5060 requires CUDA >= 12.8

# For GPU users
python3 -m pip install tensorflow[and-cuda]
# python3 -m pip install tf-nightly[and-cuda]

# For CPU users
# python3 -m pip install tensorflow


# NOTE: tensorflow-2.21.0 for GPU uses cuDNN 9.3 and CUDA 12.5
# https://www.tensorflow.org/install/source#tested_build_configurations


# --------------------
# Verify the GPU setup
# --------------------
python3 -c "import tensorflow as tf; print('TensorFlow version:', tf.__version__); print(tf.config.list_physical_devices('GPU'))"

# NOTE: When using CUDA 12.9.2

# WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
# I0000 00:00:1783348372.495756  921616 cpu_feature_guard.cc:227] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
# To enable the following instructions: AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
# TensorFlow version: 2.21.0
# W0000 00:00:1783348415.856644  921616 gpu_device.cc:2459] TensorFlow was not built with CUDA kernel binaries compatible with compute capability 12.0a. CUDA kernels will be jit-compiled from PTX, which could take 30 minutes or longer.
# W0000 00:00:1783348415.863890  921616 gpu_device.cc:2459] TensorFlow was not built with CUDA kernel binaries compatible with compute capability 12.0a. CUDA kernels will be jit-compiled from PTX, which could take 30 minutes or longer.
# [PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU'), PhysicalDevice(name='/physical_device:GPU:1', device_type='GPU')]

# --------------------
# Verify the CPU setup
# --------------------
# python3 -c "import tensorflow as tf; print('TensorFlow version:', tf.__version__); print(tf.reduce_sum(tf.random.normal([1000, 1000])))"

# WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
# I0000 00:00:1783348685.048823  922329 cpu_feature_guard.cc:227] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
# To enable the following instructions: AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
# TensorFlow version: 2.21.0
# W0000 00:00:1783348686.209576  922359 cuda_executor.cc:1755] Failed to determine cuDNN version (Note that this is expected if the application doesn't link the cuDNN plugin): INTERNAL: cuDNN error: CUDNN_STATUS_INTERNAL_ERROR
# W0000 00:00:1783348686.229885  922359 cuda_executor.cc:1755] Failed to determine cuDNN version (Note that this is expected if the application doesn't link the cuDNN plugin): INTERNAL: cuDNN error: CUDNN_STATUS_INTERNAL_ERROR
# W0000 00:00:1783348686.566466  922329 gpu_device.cc:2365] Cannot dlopen some GPU libraries. Please make sure the missing libraries mentioned above are installed properly if you would like to use GPU. Follow the guide at https://www.tensorflow.org/install/gpu for how to download and setup the required libraries for your platform.
# Skipping registering GPU devices...
# tf.Tensor(-289.61664, shape=(), dtype=float32)


# ----------------------------------------
# Install TensorBoard
# ----------------------------------------
# https://setuptools.pypa.io/en/stable/history.html#v82-0-0

# NOTE: This version includes "pkg_resources"
python3 -m pip install setuptools==81.0.0

python3 -m pip install tensorboard


# ----------------------------------------
# Install extra Python Tools
# ----------------------------------------
python3 -m pip install matplotlib
python3 -m pip install numpy
python3 -m pip install scipy
python3 -m pip install pandas
python3 -m pip install scikit-learn
