class Node {
  int data;
  Node? next;
  Node(this.data);
}

class Queue {
  Node? front;
  Node? rear;
  enqueue(int data) {
    Node newnode = Node(data);
    if (front == null && rear == null) {
      front = newnode;
      rear = newnode;
      return;
    }
    rear!.next = newnode;
    rear = newnode;
  }

  dequeue() {
    if (front == null && rear == null) {
      print("queue is empty");
      return;
    }
    front = front!.next;
  }

  display() {
    if (front == null && rear == null) {
      print("queue is empty");
      return;
    }
    Node? current = front;
    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }

  peak() {
    if (front == null && rear == null) {
      print("queue is empty");
      return;
    }
    print("peak ${front!.data}");
  }
}

void main() {
  Queue q = Queue();
  q.enqueue(5);
  q.enqueue(15);
  q.display();
  print("");
  q.dequeue();
  q.display();
}
