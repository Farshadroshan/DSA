// delete element by the possition
import 'dart:io';

void main(){
  List <int> arr = [1,2,3,4,5,6,7,8,9,10];

  print('Enter the deleting number possition: ');
  int possition = int.parse(stdin.readLineSync()!);

  if(possition < 0 || possition > arr.length ){
    print('Invalied possition');
    return;
  } 

  for(int i = possition ; i < arr.length-1 ; i++){
    arr[i-1] = arr [i];
  }

  arr.length--;

  print(arr);
}