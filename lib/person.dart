class Person {
  final String? name;
  final int? age;
  final double? height;
  int _balance = 100000;
  Person({this.name, this.age, this.height});

  void setBalance(int amt) {
    _balance = amt;
  }

  void getBalance() {
    print("My balance is $_balance");
  }
}
