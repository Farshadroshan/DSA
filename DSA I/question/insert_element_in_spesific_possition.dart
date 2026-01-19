//insert an element in a specific position in the array

import 'dart:io';

void main(){
  List <int?> arr = [1,2,3,4,5,6,7,8,9,10];

  print(arr);
  print('Enter the inserting element position:');
  int position = int.parse(stdin.readLineSync()!);

  print('Enter the inseting element: ');
  int value = int.parse(stdin.readLineSync()!);

  arr.length = arr.length+1;

  for(int i = arr.length-1 ; i > position ; i--){
    arr[i] = arr [i-1];
  }

  arr[position] = value;

  print(arr);
}