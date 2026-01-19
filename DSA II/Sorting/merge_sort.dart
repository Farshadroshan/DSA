// Merge Sort
List<int> mergeSort(List<int> list){
  if(list.length <= 1){
    return list;
  }
  int middle = list.length~/2;
  List<int> left = list.sublist(0,middle);
  List<int> right = list.sublist(middle);

  return merge(mergeSort(left),mergeSort(right));
}
List<int> merge(List<int> left , List<int> right){
  List<int> result = [];
  int leftIndex = 0 ; 
  int rightIndex = 0;

  while(leftIndex < left.length && rightIndex < right.length){
    if(left[leftIndex] < right[rightIndex]){
      result.add(left[leftIndex]);
      leftIndex++;
    }else{
      result.add(right[rightIndex]);
      rightIndex++;
    }
  }
  result.addAll(left.sublist(leftIndex));
  result.addAll(right.sublist(rightIndex));

  return result;
}
void main() {
  List<int> list = [0, 9, 1, 2, 8, 3, 7, 4, 6, 5];
  List<int> sortedList = mergeSort(list);
  print(sortedList);
}