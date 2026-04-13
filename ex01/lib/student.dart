class Student{
  String name;
  int no;
  int english;
  int math;
  int korean;

  Student(this.name, this.no, this.english, this.korean, this.math);

  int add(){
    return english + korean + math;
  }

  double average(){
    return (english + korean + math) / 3;
  }
}