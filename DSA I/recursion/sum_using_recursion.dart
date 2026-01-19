void main(){
List<int> arr = [1,2,3,4,5,6,7,8,9,10];

print(sum(arr, arr.length - 1 ));

}

int sum(List<int> arr,int  index){
  if(index < 0){
    return 0 ;
  }else{
    return arr[index] + sum(arr, index - 1);
  }
}