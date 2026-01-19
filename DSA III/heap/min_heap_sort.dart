void minHeapSort(List<int> a) {
  int n = a.length;

  // Step 1: Build a Min Heap
  for (int i = (n ~/ 2) - 1; i >= 0; i--) {
    minHeapify(a, n, i);
  }

  // Step 2: Extract min one by one and place it at the end
  for (int i = n - 1; i > 0; i--) {
    swap(a, 0, i);       // Move smallest to end
    minHeapify(a, i, 0); // Rebuild heap with reduced size
  }
}

// ✅ Min Heapify function
void minHeapify(List<int> a, int n, int index) {
  int smallest = index;
  int left = 2 * index + 1;
  int right = 2 * index + 2;

  if (left < n && a[left] < a[smallest]) {
    smallest = left;
  }

  if (right < n && a[right] < a[smallest]) {
    smallest = right;
  }

  if (smallest != index) {
    swap(a, index, smallest);
    minHeapify(a, n, smallest);
  }
}

// ✅ Swap helper function
void swap(List<int> a, int i, int j) {
  int temp = a[i];
  a[i] = a[j];
  a[j] = temp;
}

void main() {
  List<int> arr = [10, 94, 9, 5, 45, 61];
  print("Original Array: $arr");

  minHeapSort(arr);

  print("Sorted Array (Descending): $arr");
}
