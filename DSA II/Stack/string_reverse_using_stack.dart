class stackUsingArray{
  List<int> stack = [];

  void push(int data){
    stack.add(data);
  }

  int? pop(){
    if(stack.isEmpty) return null;
    return stack.removeLast();
  }

  void reverse(){
    List<int> temp = [];
    while(stack.isNotEmpty){
      temp.add(stack.removeLast());
    }
    stack = temp;
  }

  void display(){
    print(stack);
  }
  
}


void main(){
  stackUsingArray stack = stackUsingArray();

  stack.push(1);
  stack.push(2);
  stack.push(3);
  stack.push(4);
  stack.push(5);
  stack.push(6);
  
  print('before reverse');
  stack.display();

  print('after reverse');
  stack.reverse();
  stack.display();
  
}
// import 'dart:io';

// class Node{
//   int data;
//   Node? next;

//   Node(this.data);
// }

// class Stack{
//   Node? top;

//   void insert(int data){
//     Node newNode = Node(data);
//     newNode.next = top;
//     top = newNode;
//   }

//   void display(){
//     Node? temp = top;

//     while(temp != null){
//       print(temp.data);
//       temp = temp.next;
//     }
//   }

//   void reverse(){
//     Node? current = top;
//     Node? prev;
//     Node? next;

//     while(current != null){
//       next = current.next;
//       current.next = prev;
//       prev = current;
//       current = next;
//     }
//     top = prev;
//   }
// }

// void main(){
//   Stack stack = Stack();

//   stack.insert(1);
//   stack.insert(2);
//   stack.insert(3);
//   stack.insert(4);
//   stack.insert(5);

//   stack.display();

//   print('after reverse');
//   stack.reverse();
//   stack.display();
  
// }