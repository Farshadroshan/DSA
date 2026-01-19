//merge two arrays to a third array

void main(){
  List <int> a = [1,2,3,4,5];
  List <int> b = [6,7,8,9,10];
  
  List <int> c = List.filled(a.length + b.length, 0);

  for(int i = 0 ; i < a.length ; i++){
    c[i] = a[i];
  }

  for(int i = 0 ; i < b.length ; i++){
    c[a.length+i] = b[i];
  }

  print( c);
}