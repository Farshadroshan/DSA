class Stack {
  List<int> arr = [];   
  int top = -1;         

  
  void push(int data) {
    arr.add(data);
    top++;
  }

  
  int? pop() {
  if (top == -1) {
      print("Stack Underflow");
      return null;
    }
    int value = arr[top];
    arr.removeAt(top);
    top--;
    return value;
  }

  
  int? peek() {
    if (top == -1) {
      print("Stack is Empty");
      return null;
    }
    return arr[top];
  }

  
  void display() {
    if (top == -1) {
      print("Stack is Empty");
      return;
    }
    print("Stack Elements: ");
    for (int i = top; i >= 0; i--) {
      print(arr[i]);
    }
  }
}

void main() {
  Stack stack = Stack();
  stack.push(10);
  stack.push(20);
  stack.push(30);

  stack.display();

  print("Popped: ${stack.pop()}");
  print("Top Element: ${stack.peek()}");

  stack.display();
}
