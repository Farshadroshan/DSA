import 'dart:io';

class Node{
  int data;
  Node? next;
  Node? prev;

  Node(this.data);

}

class DoublyLinkedlist {
  Node? head;

  void addNodeAppend(int data){
    Node newNode = Node(data);

    if(head == null){
      head = newNode;
    }else{
      Node temp = head!;
      while(temp.next != null){
        temp = temp.next!;
      }
      temp.next = newNode;
      newNode.prev = temp;
    }
  }

  void addNodePrepend(int data){
    Node newNode = Node(data);
    newNode.next = head;
    head?.prev = newNode;
    head = newNode;

  }

  void middle(){
    Node? fast = head, slow = head;
    while(fast?.next != null){
     
      fast = fast?.next?.next;
      slow = slow?.next;
    }
    print('The middle element is ${slow?.data}');
    
  }

  void deleteMid(){
    Node? fast = head, slow = head;

    while(fast != null && fast.next != null){
      fast = fast?.next?.next;
      slow = slow?.next;
    }

    slow!.prev!.next = slow.next;
    if(slow.next != null){
      slow!.next!.prev = slow.prev;
    }
  }
  
  displayNode(){
    Node? temp = head;
    while(temp != null){
      stdout.write('${temp.data}<->');
      temp = temp.next;
    }
    print('Null');
  }

  insertAtPostion(int data , int position){
    Node newNode = Node(data);

    if(position == 1){
      newNode.next = head;
      if(head != null) head!.prev = newNode;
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
    temp.prev = newNode;

    if(temp.next != null){
      temp.next!.prev = newNode;
    }
    temp.next = newNode;

  }

  // deleteNode(int data){
  //   Node? temp = head;

  //     if(temp != null && temp.data == data){
  //       head = temp.next;
  //       if(head != null ) {head!.prev = null;
  //       return;}
  //     }

    
  //   while(temp != null && temp!.data != data){
  //     temp = temp.next;
  //   }

  //   if(temp == null){
  //     return;
  //   }

  //   if(temp.next != null){
  //     temp.next!.prev = temp.prev;
  //   }

  //   if(temp.prev != null){
  //     temp.prev!.next = temp.next;
  //   }
    
  // } 

  void deleteNode(int data) {
    Node? temp = head;

    if (temp != null && temp.data == data) {
      head = temp.next;
      head!.prev = null;
      return;
    }

    while (temp != null && temp.data != data) {
      temp = temp.next;
    }

    if (temp == null) {
      print('data not available to delete');
      return;
    }

    if (temp.next != null) {
      temp.next!.prev = temp.prev;
    }

    if (temp.prev != null) {
      temp.prev!.next = temp.next;
    }
  }

  void makeCircular() {
    if (head == null) return;

    Node? last = head;
    while (last!.next != null) {
      last = last.next;
    }

    // connect last -> head and head -> last
    last.next = head;
    head!.prev = last;

    print("Converted to Circular Doubly Linked List!");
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
  DoublyLinkedlist doublyLinkedlist = DoublyLinkedlist();
  doublyLinkedlist.addNodeAppend(10);
  doublyLinkedlist.addNodeAppend(20);
  doublyLinkedlist.addNodeAppend(30);
  doublyLinkedlist.addNodeAppend(40);
  

  doublyLinkedlist.addNodePrepend(9);
  doublyLinkedlist.addNodePrepend(8);
  doublyLinkedlist.addNodePrepend(7);
  doublyLinkedlist.addNodePrepend(6);

  doublyLinkedlist.displayNode();

  doublyLinkedlist.middle();
  doublyLinkedlist.deleteMid();
  doublyLinkedlist.displayNode();

  doublyLinkedlist.insertAtPostion(10000,3);
  doublyLinkedlist.displayNode();

  print('delete node');
  doublyLinkedlist.deleteNode(30);
  doublyLinkedlist.deleteNode(8);
  doublyLinkedlist.displayNode();

  
  print('doubly to circular');
  doublyLinkedlist.makeCircular();
  doublyLinkedlist.displayCircular();
}