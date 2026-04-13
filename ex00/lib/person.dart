class Person {
  String? name;
  int? _age;  //private (cuz of 언더바)

  Person();
  Person.name(this.name);
  Person.init(this.name, [this._age = 0]);

  set age(int age) => _age = age;
  int get age => _age ?? 0;
}