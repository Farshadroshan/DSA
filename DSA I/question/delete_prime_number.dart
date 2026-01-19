void main(){
  List <int> arr= [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15];

  for(int i = 0 ; i < arr.length ; i++ ){
    bool isprime = true ;

    if(arr[i] <= 1 ){
      isprime = false;
    }else{
      for(int j = 2 ; j < arr[i] ; j++){
        if(arr[i] % j == 0 ){
          isprime = false;
          break;
        }
      }
    }

    if(isprime){
      for(int k = i ; k < arr.length-1 ; k++){
        arr[k] = arr[k+1];
      }
      arr.length--;
      i--;
    }
  }

  print('After deleting prime number : $arr');
}