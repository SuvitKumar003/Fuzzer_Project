
#include <stdio.h>
#include <cuda_runtime.h>

__global__ void fuzz_kernel(int *data, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx < n) {
        data[idx] = (data[idx] + idx) % 1000;
    }
}

int main() {
    int size = 32768;
    int *d_data;
    
    cudaMalloc(&d_data, size * sizeof(int));
    cudaMemset(d_data, 0, size * sizeof(int));
    
    fuzz_kernel<<<32, 1024>>>(d_data, size);
    
    cudaError_t err = cudaGetLastError();
    cudaDeviceSynchronize();
    
    cudaFree(d_data);
    return err != cudaSuccess ? 1 : 0;
}
