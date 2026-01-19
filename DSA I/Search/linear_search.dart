void main(){
  List<int> list = [1,2,2000,333,44,322,12,220,11,];
  int target = 220;

  for(int i = 0 ; i < list.length; i++){
    if(list[i] == target){
      print('itemp found at ${i+1} position');
    }
  }
}