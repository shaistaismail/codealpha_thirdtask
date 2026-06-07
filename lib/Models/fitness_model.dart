class FitnessModel {
  int? id;
  String userName;
  int steps;
  int calories;
  int workoutMinutes;
  String date;

  FitnessModel({
    this.id,
    required this.userName,
    required this.steps,
    required this.calories,
    required this.workoutMinutes,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userName': userName,
      'steps': steps,
      'calories': calories,
      'workoutMinutes': workoutMinutes,
      'date': date,
    };
  }

  factory FitnessModel.fromMap(Map<String, dynamic> map) {
    return FitnessModel(
      id: map['id'],
      userName: map['userName'],
      steps: map['steps'],
      calories: map['calories'],
      workoutMinutes: map['workoutMinutes'],
      date: map['date'],
    );
  }
}