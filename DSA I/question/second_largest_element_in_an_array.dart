//second largest element in an array
// without sorting 
void main(){
    List <int> arr = [100,7000,250,30,14,-5,-11116,97];
    int Max = arr[0];
    int secondMax = arr[0];
    for(int i = 1 ;  i < arr.length ; i ++ ){
        if(arr[i] > Max){
            Max = arr[i];
        }
    }

    for(int i = 1 ; i < arr.length ; i++){
        if(arr[i] != Max && arr[i] > secondMax){
            secondMax = arr[i];
        }
    }

    print('second largest is : $secondMax');
    
}

// with sorting

// void main(){

//     List<int> arr = [1393,-332,32,333,-3,412,45,5564,5341,324,22];
//     int temp;
//     for(int i = 0 ; i < arr.length-1 ; i++ ){
//        for(int j = i+1 ; j < arr.length ; j++){
//         if(arr[i] > arr[j]){
//             temp = arr[i];
//             arr[i]= arr[j];
//             arr[j] = temp ; 
//         }
//        }
//     }

//     print(arr[arr.length-2]);

// }