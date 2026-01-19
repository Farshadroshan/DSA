
import 'dart:collection';

class StackUsingQueue {

  Queue<int> q1 = Queue<int>();
  Queue<int> q2 = Queue<int>();

  void push(int data){
    q1.addLast(data);
  }

  int? pop(){

    if(q1.isEmpty) return null;

    while(q1.length > 1){
      q2.addLast(q1.removeFirst());
    }

    int  popped = q1.removeFirst();

    Queue<int> temp = q1;
    q1 = q2;
    q2 = temp;

    return popped;
  }

  void display(){
    print(q1.toList());
  }
}

void main(){
  var st = StackUsingQueue();

  st.push(10);
  st.push(20);
  st.push(30);
  st.push(40);
  st.display();

  print(st.pop());
  st.display();
}