#include <cuda_runtime.h>

__global__ void colorToGrayscaleKernel(unsigned char * Pout, unsigned char * Pin, int w, int h){
//Pin = picture in
//Pout = picture out
// row 0: [ (0,0) (0,1) (0,2) ... ]
// row 1: [ (1,0) (1,1) (1,2) ... ]
// row 2: [ (2,0) (2,1) (2,2) ... ]
    int col = blockIdx.x * blockDim.x + threadIdx.x;
    int row = blockIdx.y * blockDim.y + threadIdx.y;

    if (col < width and row < height){
        //width pixels in each row, so use offset to access 1D index for specific pixel
        int grayoffset = width * row + col;
        //RGB image has CHANNEL times more columns than grayscale image due to RGB + 1D
        unsigned char rgbOffset = grayOffset * 3;
        unsigned char red = Pin[rgbOffset];
        unsigned char green =  Pin[rgbOffset+1];
        unsigned char blue =  Pin[rgbOffset+2];

        Pout[grayoffset] = .21f*red + .71f*green + .07f*b;
    }
}

void colorToGrayscaleConversion(unsigned char* Pout_h,unsigned char* Pin_h, int width, int height){
    //Input color image (Pin_d) - RGB image (3 bytes per pixel)
// Output grayscale image (Pout_d) - Grayscale image (1 byte per pixel)
    int colorImageSize = width * height * 3;//3 bc rgb
    int grayImageSize = width * height * 1; //1 channel

    //allocate memory on device
    unsigned char *Pin_d, *Pout_d; //ptr to pics
    cudaMalloc((void**)&Pin_d, colorImageSize);
    cudaMalloc((void**)&Pout_d, colorImageSize);

    //copy images from host to device
    cudaMemcpy(Pin_d, Pin_h, colorImageSize, cudaMemcpyHostToDevice);

    //setup device dimensions and launch kernel
    dim3 DimGrid(ceil(height/16), ceil(width/16), 1); //y,x
    dim3 DimBlock(16, 16, 1);
    colorToGrayscaleKernel<<<DimGrid, DimBlock>>>(Pout_d, Pin_d, width, height);

    //copy result from device to host
    cudaMemcpy(Pout_h, Pout_d, grayImageSize, cudaMemcpyDeviceToHost);

    //free device memory
    cudaFree(Pin_d);
    cudaFree(Pout_d);
}