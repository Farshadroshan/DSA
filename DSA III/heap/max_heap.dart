class MaxHeap {
  List<int> heap = [];
  insert(int data) {
    heap.add(data);
    heapup(heap.length - 1);
  }

  heapup(int index) {
    while (index > 0) {
      int parentindex = (index - 1) ~/ 2;
      if (heap[index] > heap[parentindex]) {
        swap(heap, index, parentindex);
        index = parentindex;
      } else {
        break;
      }
    }
  }

  void printheap() {
    print(heap);
  }

  delete() {
    if (heap.isEmpty) {
      return print("tree is emplty");
    }
    int minvalue = heap[0];
    heap[0] = heap.removeLast();
    heapdown(0);
    return minvalue;
  }

  heapdown(int index) {
    while (true) {
      int leftchild, rightchild, largest;
      leftchild = 2 * index + 1;
      rightchild = 2 * index + 2;
      largest = index;
      if (leftchild < heap.length && heap[leftchild] > heap[largest]) {
        largest = leftchild;
      }
      if (rightchild < heap.length && heap[rightchild] > heap[largest]) {
        largest = rightchild;
      }
      if (index != largest) {
        swap(heap, index, largest);
        largest = index;
      } else {
        break;
      }
    }
  }

  buildHeap(List a) {
    int n = a.length;
    for (var i = (n ~/ 2) - 1; i >= 0; i--) {
      heapdownbuild(a, i);
    }
  }

  heapdownbuild(List a, int index) {
    while (true) {
      int leftchild, rightchild, largest;

      leftchild = 2 * index + 1;
      rightchild = 2 * index + 2;
      largest = index;

      if (leftchild < a.length && a[leftchild] < a[largest]) {
        largest = leftchild;
      }
      if (rightchild < a.length && a[rightchild] < a[largest]) {
        largest = rightchild;
      }
      if (index != largest) {
        swap(a, index, largest);
        index = largest;
      } else {
        break;
      }
    }
  }
}


void swap(List heap, int i, int j) {
  int temp = heap[i];
  heap[i] = heap[j];
  heap[j] = temp;
}

void main(){
  MaxHeap maxHeap = MaxHeap();
  maxHeap.insert(5);
  maxHeap.insert(15);
  maxHeap.insert(18);
  maxHeap.insert(6);
  maxHeap.insert(12);

  maxHeap.printheap();
  maxHeap.delete();
  maxHeap.printheap();
  List a = [5, 66, 7, 2, 22, 4, 1];
  maxHeap.buildHeap(a);
  print(a);
}