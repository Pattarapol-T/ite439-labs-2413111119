/*String greet(String name, int age){
  return 'Hi $name, age $age';
}*/

String greet({
  required name, 
  int age=18,
})=> 'Hi $name, age $age'

void main(){
  //print(greet('Pattarapol',22));
  //print(greet('Natcha',20));
  print(greet(age: 21, name: 'Pattarapol'));

}