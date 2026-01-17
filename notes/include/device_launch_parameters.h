/*
 * CUDA Device Launch Parameters
 * Minimal header for autocomplete support
 */

#ifndef DEVICE_LAUNCH_PARAMETERS_H
#define DEVICE_LAUNCH_PARAMETERS_H

// Built-in variables for kernel execution
extern __device__ int threadIdx;
extern __device__ int blockIdx;
extern __device__ int blockDim;
extern __device__ int gridDim;
extern __device__ int warpSize;

// Built-in functions
extern __device__ void __syncthreads(void);
extern __device__ int __threadfence(void);
extern __device__ int __threadfence_block(void);
extern __device__ int __threadfence_system(void);

// Memory functions
extern __device__ void __shared__;
extern __device__ void __constant__;
extern __device__ void __global__;
extern __device__ void __device__;

#endif // DEVICE_LAUNCH_PARAMETERS_H
