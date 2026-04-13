import 'package:ex02/ex02.dart' as ex02;

void main(List<String> arguments) {
  Set<int> set1 = {};
  set1.add(1);
  set1.add(2);
  set1.add(3);
  set1.add(4);

  print(set1);

  var set2 = {'a', 'b', 'c'};
  set2.add('d'); // {'a', 'b', 'c', 'd'}
  set2.addAll({'e', 'f'}); // {'a', 'b', 'c', 'd', 'e', 'f'}

  set2.remove('a'); // {'b', 'c', 'd', 'e', 'f'}
  set2.removeAll({'b', 'c'}); // {'d', 'e', 'f'}

  set2.contains('a'); //false
  set2.contains('e'); //true
  set2.containsAll({'e', 'f'}); //true
  set2.clear(); // {}

  var set3 = {1, 2, 3};
  var set4 = {2, 3, 4};

  var union = set3.union(set4); // 합집합 {1, 2, 3, 4}
  print(union);
  var intersection = set3.intersection(set4); // 교집합 {2, 3}
  print(intersection);
  var difference = set3.difference(set4); // 차집합 {1}
  print(difference);

  set3.length;

  for(var item in set3){
    print(item);
  }

  set4.forEach((item) => print(item));

  List<int> nums = [1, 2, 2, 3, 4, 4, 5];

  var uniqueNums = nums.toSet();
  print(uniqueNums); // {1, 2, 3, 4, 5}

  var setA = {1, 2, 3};
  var setB = {3, 2, 1};
  var setC = {1, 2, 3};
  print(setA == setC);
  print(setsEqual(setA, setB));

  var map1 = Map();
  var map2 = Map<int, String>();
  Map<String, int> map3 = {};

  var person = {
    'name' : 'Alice',
    'age' : 10,
    'city' : 'Busan'
  };
  print(person['name']);
  print(person['gender']); // null
  person['gender'] = 'man';
  print(person['gender']); // man

  person['name'] = 'James';
  print(person['name']);
  
  var value = person['xxx'] ?? 'default';
  print(value);

  person.addAll({'phone' : '010-1111-1111', 'hobby' : 'reading'});
  print(person);

  person.remove('phone');
  print(person['phone']);

  print(person.containsKey('name')); // true
  print(person.containsValue('woman')); // false

  person.forEach((key, value) {
      print('key : $key, value : $value');
  });

  for(var key in person.keys){
    print(key);
  }

  for(var value in person.values){
    print(value);
  }

  var keyList = person.keys.toList();
  print(keyList);

  var valueList = person.values.toList();
  print(valueList);
}

bool setsEqual<T>(Set<T> a, Set<T> b){
  return a.length == b.length && a.containsAll(b);
}