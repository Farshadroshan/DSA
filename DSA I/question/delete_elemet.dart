// deleting a specific element in an array 
import 'dart:io';

void main(){
  List <int> arr = [1,2,3,4,5,6,7,8,9,10];
  int index = -1; 
  print('Before deleting array:');
  print(arr);

  print('Enter the deleting element: ');
  int element = int.parse(stdin.readLineSync()!);

  for(int i = 0 ; i < arr.length ; i++){
    if(arr[i] == element){
      index = i ; 
    }
  }

  for(int j = index  ; j < arr.length-1 ; j++ ){
    arr[j] = arr[j+1];
  }

  arr.length--;
  print('After deleting the array : ');

  print(arr);
}