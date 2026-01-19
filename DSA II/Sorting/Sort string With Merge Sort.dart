String string_merge_sort(String str){

    List<String> char = str.split('');

    List<String> mergeSort(List<String> list){

      if(list.length <= 1){
        return list;
      }

      int middle = list.length~/2;

      List<String> left = list.sublist(0,middle);
      List<String> right = list.sublist(middle);

      return merge(mergeSort(left), mergeSort(right));
    }
    List<String> sorted = mergeSort(char);
    return sorted.join('');                          
}

List<String> merge(List<String> left , List<String> right){

  List<String> result = [];
  int leftIndex = 0;
  int rightIndex = 0;

  while(leftIndex < left.length && rightIndex < right.length){
    if(left[leftIndex].compareTo(right[rightIndex]) <= 0){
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
void main(){
  String str = 'mnbvcxzlkjhgfdsapoiuytrewq';

  String sorted = string_merge_sort(str);

  print(sorted);
}