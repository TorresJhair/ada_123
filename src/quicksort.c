#include "sort.h"

static void swapInt(int *a, int *b){
  int tmp = *a;
  *a = *b;
  *b = tmp;
}

static int partition(int arr[], int left, int right) {
  int pivot = arr[right];

  // Index 'i' separa los <= al pivot
	int i = left - 1;	

	for(int j = left; j < right; j++) {
    // Si es menor
		if(arr[j] < pivot) {
      i++;
      // Lo coloca en su posicion
      swapInt(&arr[j], &arr[i]);
    }
	}

  // Index 'i' separa los menores o iguales a pivot
  // Deja en su lugar al pivot
  i++;
  swapInt(&arr[i], &arr[right]);

  // Retorna posicion pivot
  return i;
}

static void quickSortRange(int arr[], int left, int right){
  if(left >= right)
    return;

  int pivotIndex = partition(arr, left, right);
  quickSortRange(arr, left, pivotIndex - 1);
  quickSortRange(arr, pivotIndex + 1, right);
}

void quickSort(int arr[], int n){
  if(n <= 1)
    return;
  quickSortRange(arr, 0, n - 1);
}
