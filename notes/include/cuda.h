/*
 * CUDA Driver API Header
 * Minimal header for autocomplete support
 */

#ifndef CUDA_H
#define CUDA_H

#ifdef __cplusplus
extern "C" {
#endif

// Basic types
typedef int CUdevice;
typedef struct CUctx_st *CUcontext;
typedef struct CUmod_st *CUmodule;
typedef struct CUfunc_st *CUfunction;
typedef struct CUstream_st *CUstream;

// Error codes
typedef enum {
    CUDA_SUCCESS = 0,
    CUDA_ERROR_INVALID_VALUE = 1,
    CUDA_ERROR_OUT_OF_MEMORY = 2,
    CUDA_ERROR_NOT_INITIALIZED = 3
} CUresult;

#ifdef __cplusplus
}
#endif

#endif // CUDA_H
