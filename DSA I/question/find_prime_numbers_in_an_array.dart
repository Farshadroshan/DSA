// // find prime numbers in an array

// void main(){
//   List <int> arr= [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15];
 
//   print('prime numbers:');

//   for(int i = 0 ; i < arr.length ; i++){
//     int num = arr[i];
//     bool isprime = true ;

//     if(num <= 1){
//       isprime = false;
//     }else{
//       for(int j = 2 ; j < num ; j++){
//         if(num % j == 0 ){
//           isprime = false ; 
//           break;
//         }
//       }
//     }
//     if(isprime){
//       print(num);
//     }
//   }

// }


// replace the prime number in to zero

void main (){
  List <int> arr= [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15];

  for(int i = 0 ; i < arr.length ; i++){
    int num = arr[i];
    bool isPrime = true; 

    if(num <= 1){
      isPrime = false ; 
    }else{
      for(int j = 2 ; j < num ; j++){
        if(num % j == 0){
          isPrime = false;
          break; 
        }
      }
    }
    if(isPrime){
      arr[i] = 0; 
    }
  }
  print(arr);
}