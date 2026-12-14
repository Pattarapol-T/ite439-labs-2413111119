class Product{
  //fields
  final String id;
  final String name;
  final double price;
  final int Stock;
  //construtor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.Stock = 0,
  });

  String shippingLabel(){
    return price >= 1000 ?"ส่งฟรี" : "ค่าส่ง 50 บาท";
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)}บาท';

  //getter method
  bool get isInStock => Stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);



}//end of class Product

class Book extends Product{
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.Stock,
    required this.author,
  });


}//end of clas Book
void main() {
  //กำหนด object ดพิ่มเงื่อนไข fields จาก class Product
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 500);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32500);
  //แสดงข้อมูลประจำ object
  print(mouse.name);
  print(laptop.price);
  print(mouse.Stock);

  //เรียกใช้ method toString()
  print(mouse);
  print(laptop.shippingLabel());

  //เรียกใช้ getter method
  print(mouse.isInStock);
  print(laptop.priceWithVat);

  //กำหมด pbject ของ class book
  final book = Book(id: 'name', name: 'เรียน Flutter ง่ายนิดเดียว', price: 450, author: 'Natcha');
  print(book.isInStock);

  final cart = <Product>[mouse, laptop, book];
  for (final item in cart){
    print('${item.name}); -> ${item.shippingLabel()}');
  }
}//end of main() method