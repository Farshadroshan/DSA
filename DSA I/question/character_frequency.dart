//frequency in a string
void main(){
  String str = 'malayalam';
  

  for(int i = 0 ; i < str.length ; i++){
    int count= 0 ; 
    bool alreadyCount = false;
    for(int k  = 0 ; k<i ; k++){
      if(str[i] == str[k]){
        alreadyCount = true;
        break;
      }
    }
    if(!alreadyCount){  
    for(int j = 0 ; j < str.length ; j++){
      if(str[i] == str[j]){
        count++;
      }
    }
    print('${str[i] }= $count');
    }
  }

}