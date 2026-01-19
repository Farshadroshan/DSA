//remove duplicate elements in an array

void main (){

  List<int> arr = [2, 3, 4, 5, 6, 7, 8, 9, 10, 9, 8, 10, 11, 13, 15];

  for(int i = 0 ; i < arr.length ; i++){
    for(int j = i+1 ; j < arr.length ; j++){
      if(arr[i] == arr[j]){
        for(int k = j ; k < arr.length-1 ; k++){
          arr[k] = arr[k+1];
        }
        arr.length--; 
        j--;
      }
    }
  }

  for(int i = 0 ; i < arr.length ; i++){
    print(arr[i]);
  }

}