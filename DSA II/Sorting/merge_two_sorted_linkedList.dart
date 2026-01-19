class Node {
  int data;
  Node? next;

  Node(this.data);
}

class LinkedList {
  Node? head;

  // Insert a new node at the end
  void insert(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
    } else {
      Node temp = head!;
      while (temp.next != null) {
        temp = temp.next!;
      }
      temp.next = newNode;
    }
  }

  // Print the linked list
  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}

// 🔹 Function to merge two sorted linked lists
Node? mergeSortedLists(Node? l1, Node? l2) {
  if (l1 == null) return l2;
  if (l2 == null) return l1;

  if (l1.data < l2.data) {
    l1.next = mergeSortedLists(l1.next, l2);
    return l1;
  } else {
    l2.next = mergeSortedLists(l1, l2.next);
    return l2;
  }
}

void main() {
  LinkedList list1 = LinkedList();
  list1.insert(1);
  list1.insert(3);
  list1.insert(5);

  LinkedList list2 = LinkedList();
  list2.insert(2);
  list2.insert(4);
  list2.insert(6);

  Node? mergedHead = mergeSortedLists(list1.head, list2.head);

  // Print merged list
  Node? temp = mergedHead;
  while (temp != null) {
    print(temp.data);
    temp = temp.next;
  }
}
