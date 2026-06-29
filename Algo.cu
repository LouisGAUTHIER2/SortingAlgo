#include "Algo.h"

__global__ void OddSort(float* listA, int listLength) {
    // on obtient l'id du thread
    int workIndex = threadIdx.x + blockIdx.x*blockDim.x;

    // dans le cas où le thread est plus long que la list
    // ou qu'il ne correspond pas à un index impair
    // avec un nombre à la suite on ne l'execute pas
    if (workIndex >= listLength - 1 || workIndex%2 == 0) return ;

    // on vérifie s'il faut échanger les nombres
    if (listA[workIndex] > listA[workIndex + 1]) {
        float tempVal = listA[workIndex];
        listA[workIndex] = listA[workIndex + 1];
        listA[workIndex + 1] = tempVal;
    }
}

__global__ void EvenSort(float* listA, int listLength) {
    int workIndex = threadIdx.x + blockIdx.x*blockDim.x;

    if (workIndex >= listLength - 1 || workIndex%2 != 0) return;

    if (listA[workIndex] > listA[workIndex + 1]) {
        float tempVal = listA[workIndex];
        listA[workIndex] = listA[workIndex + 1];
        listA[workIndex + 1] = tempVal;
    }
}

void OddEvenSortOnGpu(float* list, int listLength) {
    float* listG =  nullptr;
    cudaMallocManaged(&listG, listLength*sizeof(float));

    // on copie les données dans la list
    for (int i = 0; i < listLength; i++) listG[i] = list[i];

    // on calcule les threads et blocks de threads nécessaire
    int threads = 256;
    int blocks = (threads + listLength - 1)/threads;

    // on lance les computations en paralléle
    for (int i = 0; i < listLength; i++) {
        EvenSort<<<blocks, threads>>>(listG, listLength);
        cudaDeviceSynchronize();
        OddSort<<<blocks, threads>>>(listG, listLength);
        cudaDeviceSynchronize();
    }

    // on retranscrit les résultats
    for (int i = 0; i < listLength; i++) list[i] = listG[i];
}