void main(){
  final scores = [82, 91, 75, 68];
  final price = [120, 45, 300];
  final nums = [3, 8, 12, 5];

  //หาค่ามากสุดของตีวแปร nums(List) โดยใช้ฟังชั่น reduce
  final maxv = nums.reduce((a,b)=> a > b ? a : b);
  print(maxv);

  final total = nums.reduce((a,b)=> a + b);
  print(total);

  final sale = price.map((p)=>p * 0.9).toList();
  print(sale);

  final passed = scores.where((s)=>s>=80).toList();
  print(passed);

  //ต้องการกำหนดตัวแปร total_score ให้หาผลรวมของคะแนนทั้งหมด
  final totalscore = scores.reduce((a,b)=>a + b);
  print(totalscore);
  //หาค่าเฉลี่ยของคะแนนทั้งหมดและแสดงทาง console
  print((totalscore / scores.length).toStringAsFixed(2));
}