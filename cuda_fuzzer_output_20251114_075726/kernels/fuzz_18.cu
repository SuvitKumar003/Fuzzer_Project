
#include <stdio.h>
#include <cuda_runtime.h>

__global__ void fuzz_kernel(int *data, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx < n) {
        data[idx] ^= idx;
    }
}

int main() {
    int size = 131072;
    int *d_data;
    
    cudaMalloc(&d_data, size * sizeof(int));
    cudaMemset(d_data, 0, size * sizeof(int));
    
    fuzz_kernel<<<128, 1024>>>(d_data, size);
    
    cudaError_t err = cudaGetLastError();
    cudaDeviceSynchronize();
    
    cudaFree(d_data);
    return err != cudaSuccess ? 1 : 0;
}
