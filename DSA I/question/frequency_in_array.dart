void main() {
  List<int> arr = [1, 2, 2, 3, 3, 3, 4, 4, 4, 4];  // Example array

  for (int i = 0; i < arr.length; i++) {
    int count = 0;
    bool alreadyCount = false;

    for (int k = 0; k < i; k++) {
      if (arr[i] == arr[k]) {
        alreadyCount = true;
        break;
      }
    }

    if (!alreadyCount) {
      
      for (int j = 0; j < arr.length; j++) {
        if (arr[i] == arr[j]) {
          count++;
        }
      }
      print('${arr[i]} = $count');
    }
  }
}
