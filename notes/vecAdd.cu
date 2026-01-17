void vecAdd(float* A, float* B, float* res, int n){
    for (int i=0; i<=n; i++){
        res[i] = A[i] + B[i];
    }
    return res;
}

//cuda optimized
#include <cuda_runtime.h>




__global__ //need this in front of c function to let compiler know this goes to gpu
//device code
void vecAddKernel(float* A_d, float*B_d, float*res_d, int n){
    int i = blockIdx.x * blockDim.x + threadIdx.x;//thread to data mapping
    //for 2 additions per thread: int i = (blockIdx.x * blockDim.x + threadIdx.x)*2; 
    //if (i<n) res_d[i] = A_d[i] + B_d[i]; res_d[i+1] = A_d[i+1] + B_d[i+1];
    if (i<n) res_d[i] = A_d[i] + B_d[i;] //each thread handles one addition, make sure i doesnt surpass arrray len
}


void vecAdd(float* A, float*B, float*res, int n){
    int size = n * sizeof(float);
    float *A_d, *B_d, *res_d;//pointers to DEVICE MEMORY!!!

    //1. allocate device memory for A, B, res
    
    //cudaMalloc(address to store pointer to allocated memory, size of allocated memory)
     cudaMalloc((void **) &A_d, size); //explicitly cast to void **
     cudaMalloc((void **) &B_d, size);
     cudaMalloc((void **) &res_d, size);


     //copy A and B into GPU/device memory
     //cudaMemcpy(ptr to destination, ptr to source, number of bytes copied, type/direction of transfer)
     cudaMemcpy(A_d, A, size, cudamemcpyHostToDevice);
     cudaMemcpy(B_d, A, size, cudamemcpyHostToDevice);

    //2. kernel launch code - to have the device perform actual vector addition

    //kernel activation - HOST CODE
    //<<<number of thread blocks (y z set to 1 implciitly), 1 d size of each thread block>>>
    //need to round up or else we get a block less than 256, or else we dont have enough threads for addition
    //ex: 300/256 = 2 blocks of threads
    dim3 DimGrid(ceil(N/256), 1, 1);
    dim3 DimBlock(256, 1, 1);
    vecAddKernel<<<DimGrid, DimBlock>>>(A_d, B_d, res_d, n);


    //3. copy C from the device memory and free device vectors
    cudaMemcpy(res, res_d, size, cudaMemcpyDeviceToHost);
    cudaFree(A_d); cudaFree(B_d); cudaFree(res_d);
}