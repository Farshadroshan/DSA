void main(){
  List<int> list = [1,2,4,5,6,7,8,9,];
  
  print(binarySearch(list, 2));
}

int? binarySearch(List<int> value , int target){
  return searchHelper(value, target, 0, value.length -1 );
}

int? searchHelper(List<int> value, int target, int start, int end){
  if(start <= end){
    int middle = (start + end)~/2;

    if(value[middle] == target){
      return middle;
    }else if(value[middle]<target){
      return searchHelper(value, target, middle + 1, end);
    }else{
      return searchHelper(value, target, start, middle - 1);
    }
    
  }
  return null;
}