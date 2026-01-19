class MinHeap {
  List<int> heap = [];
  void insert(int data) {
    heap.add(data);
    heapup(heap.length - 1);
  }

  heapup(int index) {
    while (index > 0) {
      int parentindex = (index - 1) ~/ 2;
      if (heap[index] < heap[parentindex]) {
        swap(heap, index, parentindex);
        index = parentindex;
      } else {
        break;
      }
    }
  }

  void printtree() {
    print(heap);
  }

  delete(){
    if(heap.isEmpty){
      return print('heap is empty');
    }

    int minValue = heap[0];
    heap[0] = heap.removeLast();
    heapdown(0);

    return minValue;
  }

  heapdown(int index){
    while(true){
      int left , right , smallest;
      left = 2 * index + 1;
      right = 2 * index + 2;
      smallest = index;

      if(left < heap.length && heap[left] < heap[smallest]){
        smallest = left;
      }

      if(right < heap.length && heap[right] < heap[smallest]){
        smallest = right;
      }

      if(index != smallest){
        swap(heap, index, smallest);
        index = smallest;
      }else{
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
  MinHeap heap = MinHeap();
  heap.insert(5);

  heap.insert(15);
  heap.insert(18);
  heap.insert(6);
  heap.insert(12);

  heap.printtree();


  heap.delete();

  heap.printtree();
}