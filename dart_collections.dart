import 'dart:core';

void main() {
  //List and Its Operations
  List<int> numbers = [1, 2, 3, 4, 5];
  print(numbers);
  numbers.add(7); // Add Function: It add values at the end.
  print(numbers);
  numbers.insert(
    5,
    6,
  ); // Insert Function: It add values at the specified index,position.
  print(numbers);
  numbers.remove(6); // It removes the given,first match values.
  print(numbers);
  numbers.removeAt(5); // It removes the given index value.
  print(numbers);

  //Set and Its Operations
  Set<int> s = {1, 2, 3, 3}; // It doesnot allow duplication.
  print(s);
  s.add(5); // It add the value at the end.
  print(s);
  s.remove(5);
  print(s);

  // Map and Its Functions
  Map<String, int> marks = {"Ahmad": 40, "Ali": 45, "Noman": 48};
  print(marks);
  print(marks["Ahmad"]);
  marks.update("Ahmad", (oldvalue) => 42);
  print(marks);
  marks["Bilal"] = 46;
  print(marks);

  //List.Map to Transform Data
  List<int> number = [1, 2, 3, 4, 5];
  print("Simple List");
  print(number);
  var new_number = number.map((n) => n * 2);
  print("New List");
  print(new_number.toList());
  // List.Where for Filtering
  print("The given list is: $number");
  List<int> number1 = [1, 2, 3, 4, 5];
  var even_numbers = number1.where((n) => n % 2 == 0).toList();
  print("The even numbers are:$even_numbers");
  // List.Reduce for Sum
  List<int> number2 = [1, 2, 3, 4, 5];
  var sum = number2.reduce((value, element) => value + element);
  print(sum);
  //List.Reduce for Multiplication
  List<int> numbers3 = [1, 2, 3, 4, 5];
  var mul = numbers3.reduce((value, element) => value * element);
  print(mul);

  // Record  of 5 Students
  List<Map<String, dynamic>> student = [
    {"name": "Ali", "age": 18, "marks": 74},
    {"name": "Ahmad", "age": 17, "marks": 85},
    {"name": "Subhan", "age": 16, "marks": 86},
    {"name": "Abdullah", "age": 17, "marks": 74},
    {"name": "Meer", "age": 15, "marks": 72},
  ];
  // Sort by Marks Desecending
  student.sort((a, b) => b["marks"].compareTo(a["marks"]));
  for (var s in student) {
    print("${s["name"]} - ${s["marks"]}");
  }
  // Filter marks greater than 75
  var filtered_Stu = student.where((s) => s["marks"] > 75).toList();
  for (var s1 in filtered_Stu) {
    print("\n${s1["name"]} - ${s1["marks"]}");
  }
  // Search Student by Name
  String search_name = "Subhan";
  var result = student
      .where(
        (student) =>
            student["name"].toString().toLowerCase() ==
            search_name.toLowerCase(),
      )
      .toList();
  if (result.isNotEmpty) {
    for (var s2 in result) {
      print("\n${s2["name"]} - ${s2["marks"]}");
    }
  }
}
