class Queue{
  List<int> queue =[];

  void enqueue(int data){
    queue.add(data);
     
  }

  int? dequeue(){
    if(queue.isEmpty){
      print('Queue is empty');
      return null;
    }
    int removed  = queue.removeAt(0);
     
    return removed;
  }

  int? peek(){
    if(queue.isEmpty){
      print('Queue is empty');
      return null;
    }
    return queue.first;
  }

  void display(){
    print('Queue: $queue');
  }
}

void main(){
  Queue q = Queue();

  q.enqueue(10);
  q.enqueue(20);
  q.enqueue(30);
  q.enqueue(40);
  
  q.display();

  q.dequeue();
  q.display();

  print('Front element is :${q.peek()}');

 
}