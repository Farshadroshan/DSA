void main(){
  List<int> num = [1, 2, 3, 4, 5];
  int temp ; 
  for(int i = 0 ; i < num.length/2 ; i++){

    temp = num[i];
    num[i] = num[num.length-1-i];
    num[num.length -1-i] = temp;
  }

  print(num);
}