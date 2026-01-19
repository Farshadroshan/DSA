void main(){
  List <int> arr = [1,2,3,4,5,6,7,8,9,9423,434,32,4];

  int max = arr[0];

  for(int i = 1 ; i < arr.length ; i++){
    if(arr[i] > max){
      max = arr[i];
    }
  }
  print('Largest element $max');
}