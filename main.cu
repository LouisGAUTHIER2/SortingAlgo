#include <stdio.h>
#include <iostream>
#include <stdlib.h>
#include <time.h>
#include "Algo.h"

using namespace std;

float* GenerateList(int length) {
    float* list = (float*)malloc(length * sizeof(float));

    for (int i = 0; i < length; i++) {
        list[i] = rand()/(float)RAND_MAX;
    }

    return list;
}

void ShowList(float* list, int length)
{
    for (int i = 0; i < length && i < 6; i++) {
        cout << list[i];

        if (i < length - 1 && i < 5) cout << ", ";
    }
    cout << endl;
}

int main(int, char**)
{
    int basicListLength = 10000;
    float* basicList = GenerateList(basicListLength);

    // on affiche l'etat initiale de la liste
    cout << "List actuelle : ";
    ShowList(basicList, basicListLength);
    
    // ensuite on va la trier
    clock_t startTime = clock();
    OddEvenSortOnGpu(basicList, basicListLength);
    clock_t endTime = clock();

    // on affiche le résultat
    cout << "List finale : ";
    ShowList(basicList, basicListLength);
    cout << "Temps d'execution : " << (double)(endTime - startTime)/CLOCKS_PER_SEC << " s" << endl;
}
