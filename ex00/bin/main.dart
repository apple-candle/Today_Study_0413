import 'dart:io';

import 'package:ex00/person.dart';
import 'package:ex00/user.dart';

void main(List<String> arguments) {
  
  //-----------------------------------------------------------------

  int quest2 = 1;
  int count = 0;
  for(int i = 0; i < 50; i++){
    if(quest2 % 3 == 0){
      print(quest2);
      quest2++;
      count++;
    }
    else{
      quest2++;
    }
  }
  print('$count : 개');

  //-----------------------------------------------------------------
  int add = 0;
  int add2 = 0;
  int n = 101;
  for(int i = 0; i < n; i++){
    add = add + add2;
    print(add);
    add2++;
  }

  int i = 0;
  while(i < n){
    add = add + add2;
    print(add);
    add2++;
    i++;
  }

  //-----------------------------------------------------------------

  for(int i = 2; i < 10; i++){
    for(int j = 2; j < 10; j++){
      int multi = i * j;
      if(multi >= 30){
        print('$i X $j = $multi (over 30)'); 
      }
      else{
        print('$i X $j = $multi');
      }
    }
  }

  //-----------------------------------------------------------------
  int quest5 = 10;
  int quest5_2 = 3;
  int diff = (quest5 - quest5_2).abs();

  if (diff < 2) {
    print('$diff는 소수가 아닙니다.');
  } 
  else {
    bool isPrime = true;

    for (int i = 2; i < diff; i++) {
      if (diff % i == 0) {
        isPrime = false;
        break;
      }
    }

    if (isPrime) {
      print('$diff는 소수입니다.');
    } 
    else {
      print('$diff는 소수가 아닙니다.');
    }
  }

  //-----------------------------------------------------------------
  int nNum = 5;
  for(int i = 0; i < nNum; i++){
    for (int j = 0; j < nNum - i - 1; j++) {
      stdout.write(' ');
    }
    for (int k = 0; k < (2 * i + 1); k++) {
      stdout.write('*');
    }
    print('');
  }

  //-----------------------------------------------------------------

  List<String> src = ['a', 'b', 'c', 'b', 'a'];
  String s = 'abcdc';
  src = s.split('');
  List<String> reverseStr = [];
  int j = src.length;

  test(10, null);
  test2(20, '가나다');

  var person = Person();
  person.name = 'james';
  print('person.name = ${person.name}');
  person.age = 10;
  print('person.age : ${person.age}');

  var person2 = Person.name('James');
  print(person2.name);

  var user = User(username: 'aaa');
  var user2 = User(username: 'bbb', age: 23);

  print(user.username);
  print(user.age);
  print(user2.username);
  print(user2.age);
}


// 1. 1~10 까지의 수를 출력하되 숫자 뒤에 '짝수' 또는 '홀수'가 표기되도록 합니다
// 2. 1~50 까지의 수 중 3의 배수만 출력하고, 그 개수를 출력하세요
// 3. 변수에 설정한 값(정수 : n)만큼 1부터 n까지의 합계를 계산하세요(for, while 둘 다 사용)
// 4. 구구단 2단~9단까지 출력하되 결과가 30보다 큰 경우 'over 30'를 함께 출력하세요
// 5. 주어진 값(변수에 값 설정 - 정수)이 소수(prime number)인지 판별하세요
//    *소수 : 1과 자기자신으로만 나누어지는 수
// 6. n=5일때, 별 모양 출력하기(산 모양)
// 7. 1부터 100까지 출력하기(3의 배수 - Fizz, 5의 배수 - Buzz, 7의 배수 - Bang, 공배수(예: 3과 5 - FizzBuzz) - (우선순위 3, 5, 7 모든 조합 처리))
// 8. 주어진 문자열이 회문인지 판별하기(회문: 뒤집어도 같은 문자열)
// test함수 - 매개변수 1 : 필수 매개변수(int), 매개변수 2 : 필수 매개변수(널허용 : 문자열)

// ------------------------------------------------------------------

int stringLength(String s){
  return s.length;
}

// 함수 매개 변수
int f(int n1, int n2){
  return n1 + n2;
}

// 선택 매개변수
int f1(int n1, [int n2 = 1]){ // 위치를 바꾸면 안돼!
  return n1 + n2;
}

// 이름 있는 파라미터
void f2(String name, {required int age, String gender = 'unknown'}){
  print('name : $name, age : $age, gender : $gender');
}

int add(int n1, int n2){
  print('더하기');
  return n1 + n2;
}

int multiple(int n1, int n2){
  print('곱하기');
  return n1 * n2;
}

int divide(int n1, int n2){
  print('나누기');
  return n1 % n2;
}

int subtract(int n1, int n2){
  print('빼기');
  return n1 - n2;
}

// test함수 - 매개변수 1 : 필수 매개변수(int), 매개변수 2 : 필수 매개변수(널 허용 : 문자열)
void test(int num1, String? num2){
  print('$num1, $num2');
}

//test2 함수 - 매개변수 1 : 필수 매개변수(int), 매개변수 2 : 선택 매개변수(널 허용 : 문자열)
void test2(int num1, [String? num2]){
  print('$num1, $num2');
}

//test3 함수 - 매개변수 1 : 필수 매개변수(int), 매개변수 2 : 네임드 파라미터(필수, 널 허용), 매개변수 3 : 네임드 파라미터(선택, 기본값 : true)
void test3(int num1, {required int? num2, tf = true}){
  print('$num1, $num2, $tf');
}


// 1. 일단 한 번 출력해보기
// 2. null로 만들어서 출력해보기
// 3. 타입명에 ? 넣어서 한 번 더 해보기
// 4. print에 ?? 넣어보기
// 5. ??= 연산자 써보기
// 6. 함수 호출?
// 7. 바깥에 변수 선언해보기
// 8. 상수 const와 final의 차이
// 9. var와 dynamic