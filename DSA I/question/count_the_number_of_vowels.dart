void main(){
  String text = 'hello world, dart is awesome!';

  int count = 0 ;

  for(int i = 0 ; i < text.length ; i++){
    String char = text[i].toLowerCase();

    if('aeiou'.contains(char)){
      count++;
    }
  }
  print(count);
}