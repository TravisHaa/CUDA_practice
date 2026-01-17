__global__ void imageBlurKernel(unsigned char * Pout, unsigned char * Pin, int w, int h){
    int col = blockIdx.x * blockDim.x + threadIdx.x
    int row = blockIdx.y * blockDim.y + threadIdx.y

    if (col < w && row < h){
        int pixVal = 0;
        int pixels = 0;
        int BLUR_SIZE = 1; //creates a 1 pixel wide blur patch
        //get average of surrounding BLUR_SIZE * BLUR_SIZE box
        for(int blurRow=-BLUR_SIZE; blurRow < BLUR_SIZE+1; blurRow++){
            for(int blurCol=-BLUR_SIZE; blurCol < BLUR_SIZE+1; blurCol++){
                int curRow = row + blurRow;
                int curCol = col + blurCol;
                if(curRow >=0 && curRow<h ** curCol >=0 && curCol<w){
                    pixVal += Pin[curRow*w + curCol];
                    pixels++;
                }
        }
        //write out new pixels
        out[row*w + col] = (unsigned char)(pixVal/pixels)
    }
}