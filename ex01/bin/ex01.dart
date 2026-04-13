import 'package:ex01/student.dart';

void main(List<String> arguments) {
  var student1 = Student('김', 1, 90, 80, 83);
  var student2 = Student('이', 2, 70, 79, 81);
  var student3 = Student('박', 3, 89, 90, 92);

  int first = student1.add();
  int second = student2.add();
  int third = student3.add();

  double average1 = student1.average();
  double average2 = student2.average();
  double average3 = student3.average();

  print('학생명 : ${student1.name}, 학생의 총점 : $first, 평균 : $average1');
  print('학생명 : ${student2.name}, 학생의 총점 : $second, 평균 : $average2');
  print('학생명 : ${student3.name}, 학생의 총점 : $third, 평균 : $average3');

  
}
