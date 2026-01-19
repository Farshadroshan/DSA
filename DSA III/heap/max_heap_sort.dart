// void heapSort(List<int> a) {
//   int n = a.length;

//   // Step 1: Build a Max Heap
//   for (int i = (n ~/ 2) - 1; i >= 0; i--) {
//     heapify(a, n, i);
//   }

//   // Step 2: Extract elements one by one from the heap
//   for (int i = n - 1; i > 0; i--) {
//     swap(a, 0, i); // Move max to the end
//     heapify(a, i, 0); // Heapify the reduced heap
//   }
// }

// // Corrected Heapify function (Max Heap)
// void heapify(List<int> a, int n, int index) {
//   int largest = index;
//   int leftChild = 2 * index + 1;
//   int rightChild = 2 * index + 2;

//   if (leftChild < n && a[leftChild] > a[largest]) {
//     largest = leftChild;
//   }
//   if (rightChild < n && a[rightChild] > a[largest]) {
//     largest = rightChild;
//   }

//   if (largest != index) {
//     swap(a, index, largest);
//     heapify(a, n, largest); // Recursively heapify affected subtree
//   }
// }

// // Swap function
// void swap(List<int> a, int i, int j) {
//   int temp = a[i];
//   a[i] = a[j];
//   a[j] = temp;
// }

// void main() {
//   List<int> arr = [0, 9, 1, 2, 8, 3, 7, 4, 6, 5];
//   print("Original Array: $arr");
//   heapSort(arr);
//   print("Sorted Array: $arr");
// }


 void heapsort(List<int> heap){
     
     int n = heap.length;
     
     for(int i = (n ~/ 2) -1 ; i >= 0 ; i--){
         heapify(heap , n , i);
     }
     
     for(int i = n - 1; i > 0 ; i--){
         swap(heap , 0 , i);
         heapify(heap , i , 0);
     }
 }
 
 
 void heapify(List<int> heap , int n , int index){
     int largest = index;
     int leftchild = 2 * index + 1;
     int rightchild = 2 * index + 2;
     
     if(leftchild < n && heap[leftchild] > heap[largest]){
         largest = leftchild;
     }
     
     if(rightchild < n &&  heap[rightchild] > heap[largest]){
         largest = rightchild;
     }
     
     if(index != largest){
        swap(heap, index , largest);
        heapify(heap, n , largest);
     }
 }
 
 void swap(List<int>heap , int i , int j){
     int temp = heap[i];
     heap[i] = heap[j];
     heap[j] = temp;
 }
 
 void main(){
     List<int> arr = [0, 9, 1, 2, 8, 3, 7, 4, 6, 5];
     
     heapsort(arr);
     print(arr);
 }