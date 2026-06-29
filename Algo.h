#ifndef __algo_h__
#define __algo_h__

__global__ void OddSort(float* listA, int listLength);
__global__ void EvenSort(float* listA, int listLength);
void OddEvenSortOnGpu(float* list, int listLength);

#endif