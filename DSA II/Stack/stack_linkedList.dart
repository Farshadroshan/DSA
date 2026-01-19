class Node{
  int data;
  Node? next;

  Node(this.data);
}

class Stack {
  Node? top;

  void pushStack(int data){
    Node? newNode = Node(data);

      newNode.next = top;
      top = newNode;
    
  }

  void displayStack(){
    Node? temp = top;

    if(top == null){
      print('Stack is empty');
      return;
    }
    while(temp != null){
      print(temp.data);
      temp = temp.next;
    }
  }

  int? popStack(){
    if(top == null){
      print('Stack is empty');
      return null;
    }
    int poppedData = top!.data;
    top = top!.next;
    return poppedData;
  }

  void deleteMid(){
    Node? fast = top;
    Node? slow = top;

    Node? prev;

    while(fast?.next != null){
      fast = fast?.next?.next;
      prev = slow;
      slow = slow?.next;
    }

    prev!.next = slow?.next;
  }

  int? peek(){
    if(top == null){
      print('stack is empty');
      return null;
    }
    return top!.data;
  }

  void reverse() {
    Node? prev = null;
    Node? current = top;
    Node? nextNode;

    while (current != null) {
      nextNode = current.next;
      current.next = prev;
      prev = current;
      current = nextNode;
    }

    top = prev;
  }


  void deleteNode(int data){
    if(top == null){
      print('stack is empty');
      return;
    }

    if(top!.data == data){
      top = top!.next;
      print('Delete node :$data');
      return;
    }
    Node? temp = top;
    Node? prev;

    while(temp != null && temp.data != data){
      prev = temp;
      temp = temp.next;
    }
    if(temp == null){
      print('Node with value $data not found');
      return;
    }

    prev!.next = temp.next;
    print('delete node : $data');
  }
}

void main(){
  Stack stack = Stack();
  stack.pushStack(1);
  stack.pushStack(2);
  stack.pushStack(3);
  stack.pushStack(4);
  stack.pushStack(5);
  stack.pushStack(6);
  stack.pushStack(7);

  stack.popStack();
  

  stack.deleteMid();
  stack.displayStack();

  stack.peek();

  stack.deleteNode(5);
}

