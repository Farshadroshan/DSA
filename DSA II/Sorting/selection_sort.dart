// Selection Sort
void main(){
    List<int> arr = [4, 5, 2, 34, 4, 6, 23, 3, 45, 4235, 345];

    for(int i = 0 ; i < arr.length - 1; i++){
      int min = i;

      for(int j = i + 1; j < arr.length; j++){
        if(arr[j] < arr[min]){
          min = j;
        }
      }

      int temp = arr[min];
      arr[min] = arr[i];
      arr[i] = temp;
    }
  print(arr);
}