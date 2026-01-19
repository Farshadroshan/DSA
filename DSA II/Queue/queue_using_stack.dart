class QueueUsingStack {
  List<int> s1 = [];
  List<int> s2 = [];

  
  void enqueue(int data) {
    s1.add(data);
  }

  
  int? dequeue() {
    if (s1.isEmpty) return null;

    
    while (s1.isNotEmpty) {
      s2.add(s1.removeLast());
    }

     
    int front = s2.removeLast();

     
    while (s2.isNotEmpty) {
      s1.add(s2.removeLast());
    }

    return front;
  }

  void display() {
    print(s1);
  }
}

void main() {
  var q = QueueUsingStack();
  q.enqueue(10);
  q.enqueue(20);
  q.enqueue(30);
  q.display(); // [10, 20, 30]

  print(q.dequeue()); // 10
  q.display();        // [20, 30]
}
