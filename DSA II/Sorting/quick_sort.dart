//  // Quick Sort
// void quicksort(List<int> list,int start ,int end){
//   if(start < end){
//     int pivotIndex = partition(list, start, end);
//     quicksort(list, start, pivotIndex -1);
//     quicksort(list, pivotIndex + 1, end);
//   }
// }

// int partition(List<int> list, int start,int end){

//   int pivot = list[end];
//   int i = start - 1;

//   for(int j = start ; j < end ;j++){
//     if(list[j] < pivot){
//       i++;
//       swap(list, i, j);
//     }
//   }
//   swap(list, i + 1, end);
//   return i + 1;
// }
// swap(List<int> list, int i , int j){
//   int temp = list[i];
//   list[i] = list[j];
//   list[j] = temp;
// }
// void main(){
//   List<int> list = [0, 9, 1, 2, 8, 3, 7, 4, 6, 5];

//   quicksort(list, 0, list.length - 1);
//   print(list);
// }

void quickSort(List<int> list, int start , int end){
  if(start < end){

    int pivotIndex = paritition(list,start,end);
    quickSort(list,start,pivotIndex -1);
    quickSort(list,pivotIndex+1 , end);
  }
}

int paritition(List<int> list, int start, int end){
  int pivot = list[end];
  int i = start - 1;
  
  for(int j = start ; j < end; j++){
    if(list[j] < pivot){
      i++;
      swap(list,i,j);
    }
  }
  swap(list,i + 1, end);
  return i + 1;
}

void swap(List<int> list, int i , int j){
  int temp = list[i];
  list[i] = list[j];
  list[j] = temp;
}


void main(){
  List<int> list = [0, 9, 1, 2, 8, 3, 7, 4, 6, 5];
  
  quickSort(list,0 , list.length -1);
  print(list);
}