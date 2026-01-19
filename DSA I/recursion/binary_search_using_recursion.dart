void main(){
  print( binarySearch([1,2,3,4,5,6,7,8,],6));
}

int? binarySearch(List <int> value , int target){
  return searchHelper(value, target, 0, value.length - 1);
}

int? searchHelper(List <int> value , int target , int start , int end){
  if(start <= end){
    int middile = (start + end )~/2;

    if(value[middile] == target ){
      return middile;
    }else if(value[middile] < target){
      return searchHelper(value, target, middile + 1, end);
    }else{
      return searchHelper(value, target, start, middile - 1);
    }
  }
  return null;
}