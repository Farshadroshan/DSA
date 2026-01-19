class PriorityQueue {
  List<int> heap = [];

  // Insert element into the priority queue
  void enqueue(int value) {
    heap.add(value);
    _heapifyUp(heap.length - 1);
  }

  // Remove the highest priority (max) element
  int? dequeue() {
    if (heap.isEmpty) return null;

    int max = heap[0];
    heap[0] = heap[heap.length - 1];
    heap.removeLast();
    _heapifyDown(0);
    return max;
  }

  // Peek: See the highest priority element
  int? peek() {
    if (heap.isEmpty) return null;
    return heap[0];
  }

  bool isEmpty() {
    return heap.isEmpty;
  }

  // -------- Helper Methods --------
  void _heapifyUp(int index) {
    while (index > 0) {
      int parent = (index - 1) ~/ 2;
      if (heap[index] > heap[parent]) {
        _swap(index, parent);
        index = parent;
      } else {
        break;
      }
    }
  }

  void _heapifyDown(int index) {
    int length = heap.length;

    while (true) {
      int left = 2 * index + 1;
      int right = 2 * index + 2;
      int largest = index;

      if (left < length && heap[left] > heap[largest]) {
        largest = left;
      }

      if (right < length && heap[right] > heap[largest]) {
        largest = right;
      }

      if (largest != index) {
        _swap(index, largest);
        index = largest;
      } else {
        break;
      }
    }
  }

  void _swap(int i, int j) {
    int temp = heap[i];
    heap[i] = heap[j];
    heap[j] = temp;
  }
}

void main() {
  PriorityQueue pq = PriorityQueue();

  pq.enqueue(5);
  pq.enqueue(3);
  pq.enqueue(10);
  pq.enqueue(8);

  print("Priority Queue Heap: ${pq.heap}");
  print("Peek: ${pq.peek()}");       // Highest priority element

  print("Dequeue: ${pq.dequeue()}"); // Removes 10
  print("After Dequeue: ${pq.heap}");

  pq.enqueue(15);
  print("After Enqueue 15: ${pq.heap}");

  while (!pq.isEmpty()) {
    print("Removed: ${pq.dequeue()}");
  }
}
