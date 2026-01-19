void main(){
  List<int> arr = [12, 4, 8, 10, 3, 7, 9, 2];

  int i = 0 ;
  int maxOdd = 0;

  while (i < arr.length){
    if(arr[i] % 2 != 0 ){
      if( arr[i]>maxOdd){
        maxOdd = arr[i];
      }
    }
    i++;
  }

  
    print(maxOdd);
  
}