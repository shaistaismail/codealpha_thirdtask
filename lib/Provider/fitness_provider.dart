import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/fitness_model.dart';

class FitnessProvider extends ChangeNotifier {
  List<FitnessModel> fitnessList = [];

  Future addFitnessData(FitnessModel model) async {
    await DatabaseHelper.instance.insertData(model);
    notifyListeners();
  }

  Future fetchData(String userName) async {
    fitnessList =
    await DatabaseHelper.instance.getUserData(userName);

    notifyListeners();
  }

  int get totalSteps {
    return fitnessList.fold(0, (sum, item) => sum + item.steps);
  }

  int get totalCalories {
    return fitnessList.fold(0, (sum, item) => sum + item.calories);
  }

  int get totalWorkout {
    return fitnessList.fold(
        0, (sum, item) => sum + item.workoutMinutes);
  }
}