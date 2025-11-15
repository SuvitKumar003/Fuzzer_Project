
#include <stdio.h>
#include <cuda_runtime.h>

__global__ void edge_kernel(int *data) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    data[idx] = idx;
}

int main() {
    int size = 2048;
    int *d_data;
    
    cudaError_t err = cudaMalloc(&d_data, size * sizeof(int));
    if (err != cudaSuccess) {
        printf("MALLOC_ERROR: %s\n", cudaGetErrorString(err));
        return 1;
    }
    
    edge_kernel<<<2048, 1>>>(d_data);
    
    err = cudaGetLastError();
    if (err != cudaSuccess) {
        printf("KERNEL_ERROR: %s\n", cudaGetErrorString(err));
        cudaFree(d_data);
        return 1;
    }
    
    cudaDeviceSynchronize();
    printf("SUCCESS\n");
    
    cudaFree(d_data);
    return 0;
}
