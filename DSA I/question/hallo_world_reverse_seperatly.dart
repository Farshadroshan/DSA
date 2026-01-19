void main (){
  String char = 'hallo world';

  String reversed = '';

  for(int i = char.length-1 ; i >= 0 ; i--){
    reversed += char[i];
  }

  print(reversed);
}

// void mian(){
//   String char  = 'hello world';

//   String reverse = char.split('').reversed.join('');
//   print(reverse);
// }