// Find unique elements in an array
void main(){
  List <int> arr= [2, 2, 10, 15, 3, 4,4, 5, 6, 7, 8, 9, 10, 11, 13, 15];

  for(int i = 0 ; i < arr.length; i++){
    int count = 0 ; 
    for(int j = 0 ; j < arr.length; j++){
      if(arr[i] == arr[j]){
        count++;
      }
    }
    if(count == 1 ){
      print(arr[i]);
    }
  }
}