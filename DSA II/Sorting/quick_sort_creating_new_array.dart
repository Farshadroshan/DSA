List<int> quicksort(List<int> list){

  if(list.length <= 1){
    return list;
  }

  int pivot = list[list.length ~/ 2];

  List<int> left =[];
  List<int> right = [];
  List<int> equal = [];

  for(var i in list){
    if(i < pivot){
      left.add(i);
    }else if(i > pivot){
      right.add(i);
    }else{
      equal.add(i);
    }
  }

  return [...quicksort(left), ...equal, ...quicksort(right)];
}

void main(){
  print(quicksort([2,45,6,1,2,9]));
}