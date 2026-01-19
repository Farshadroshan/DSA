import 'dart:io';

class Node{
  int data;
  Node? next;

  Node(this.data);
}

class SinglyLinkedlist{
  Node? head;
  //Node Append
  addNodeAppend(int data){
    if(head == null){
      head = Node(data);
    }else{
      Node temp = head!;

      while(temp.next != null){
        temp = temp.next!;
      }
      temp.next = Node(data);
    }
  }

  // Node Prepend
  addNodePrepend(int data){
    Node newNode = Node(data);
    newNode.next = head;
    head = newNode;
  }


  displayNode(){
    Node? temp = head;

    while (temp != null){
      stdout.write('${temp.data} -> ');
      temp = temp.next;
    }
    print('null');

  }

  void getMid(){
    Node? fast = head;
    Node? slow = head;

    while(fast?.next != null){
      fast = fast?.next?.next;
      slow = slow?.next;
    }
    print(slow?.data);
  }
  void deleteMid(){
    Node? fast = head;
    Node? slow = head;
    Node? prev;

    while(fast?.next != null){
      prev = slow;
      fast = fast?.next?.next;
      slow = slow?.next;
    }
    prev!.next = slow?.next;
  }

  deleteNode(int data){
    Node? temp = head;
    Node? prev;

    if(head!.data == data){
      head = head!.next;
      return;
    }

    while(temp != null && temp!.data != data){
      prev = temp;
      temp = temp.next;
    }
    prev!.next = temp!.next;
  } 

  insertAtPostion(int data , int position){
    Node newNode = Node(data);

    if(position == 1){
      newNode.next = head;
      head = newNode;
      return;
    }

    Node? temp = head;
    int count = 1;

    while(temp != null && count < position -1){
      temp = temp.next;
      count++;
    }

    if(temp == null){
      print('position reage is not found');
      return;
    }

    newNode.next = temp.next;
    temp.next = newNode;

  }

  void mergeList(SinglyLinkedlist otherList){
    if(head == null){
      head = otherList.head;
    }else{
      Node temp = head!;

      while(temp.next != null){
        temp = temp.next!;
      }
      temp.next = otherList.head;
    }
  }

  reverse(){
    Node? current = head;
    Node? next;
    Node? prev;

    while(current != null){
      next = current.next;
      current.next = prev;
      prev = current;
      current = next;
    }
    head = prev;
  }

   makeCircular(){
        Node? temp = head;
        while(temp!.next != null){
            temp = temp.next;
        }
        temp.next = head;
    }
    
    displayCircular(){
        Node? temp = head;
        do{
            stdout.write('${temp!.data} ->');
            temp = temp.next;
        }while(temp != head);
        print('back to head');
    }
}

void main(){
  SinglyLinkedlist linkedList = SinglyLinkedlist();

  linkedList.addNodeAppend(1000);
  linkedList.addNodeAppend(20000);
  linkedList.addNodeAppend(30000);

  linkedList.addNodePrepend(10);
  linkedList.addNodePrepend(20);
  linkedList.addNodePrepend(30);
  linkedList.addNodePrepend(20);

  linkedList.displayNode();

  print('Mid is: ');
  linkedList.getMid();

  print('After deleting middile element:');
  linkedList.deleteMid();
  linkedList.displayNode();

  print('After deleting a value:');
  linkedList.deleteNode(30);
  linkedList.displayNode();

  print('inserting at specific position');
  linkedList.insertAtPostion(1000, 2);
  linkedList.displayNode();

  print('Reversing');
  linkedList.reverse();
  linkedList.displayNode();

  print('Merged List');
  SinglyLinkedlist ls1 = SinglyLinkedlist();
  ls1.addNodeAppend(10);
  ls1.addNodeAppend(20);
  ls1.addNodeAppend(30);
  ls1.addNodeAppend(40);

  SinglyLinkedlist ls2 =SinglyLinkedlist();
  ls2.addNodeAppend(50);
  ls2.addNodeAppend(60);
  ls2.addNodeAppend(70);
  ls2.addNodeAppend(80);

  ls1.mergeList(ls2);
  ls1.displayNode();


  print('singly to circular');
  linkedList.makeCircular();
  linkedList.displayCircular();

  
}