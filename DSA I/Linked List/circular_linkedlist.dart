import 'dart:io';
class Node{
  int data;
  Node? next;

  Node(this.data);
}

class CircularLinkedlist {
  Node? head;

  void addNode(int data){
    Node newNode = Node(data);

    if(head == null){
      head = newNode;
      head!.next = head;
    }else{
      Node temp = head!;
      while(temp.next != head){
        temp = temp.next!;
      }
      temp.next = newNode;
      newNode.next = head;
    }
  }

  void display(){
    Node? temp = head;
    do{
      stdout.write('${temp!.data}->');
      temp = temp.next;
    }while(temp != head);
    print('back to head');
  }
}

void main(){
  CircularLinkedlist cll = CircularLinkedlist();

  cll.addNode(10);
  cll.addNode(20);
  cll.addNode(30);
  cll.addNode(40);
  cll.addNode(50);

  cll.display();
}