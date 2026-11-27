void main() {
  Map<String, List<int>> students = {
    'A': [5, 4],
    'b': [3, 4],
    'c': [5, 5],
    'd': [2, 3],
    'e': [4, 4],
  };

  double getAverage(List<int> mark) {
    int totalMark = 0;
    for (var mark in mark) {
      totalMark += mark;
    }

    return totalMark / mark.length;
  }

  double max = 0;
  String best = '';

  for (String name in students.keys) {
    double avg = getAverage(students[name]!);

    print('$name: $avg');

    if (avg > max) {
      max = avg;
      best = name;
    }
  }
  print("\n Best student is  $best");

  bool found = false;

  for (String name in students.keys) {
    if (getAverage(students[name]!) < 3.5) {
      print(name);
      found = true;
    }
  }

  if (!found) {
    print("YOu all good boys and girs");
  }
}
