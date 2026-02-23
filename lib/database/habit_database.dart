import 'package:flutter/material.dart';
import 'package:habit_tracker/models/app_settings.dart';
import 'package:habit_tracker/models/habit.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class HabitDatabase extends ChangeNotifier {
  static late Isar isar;

  /*
    S E T U P
  */
  // I NI T I A L I Z E --D A T A B A S E
  static Future<void> initialize() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [HabitSchema, AppSettingsSchema],
      directory: dir.path,
    );
  }

  //Save first date of app startup
  Future<void> saveFistLaunchDate() async {
    final existingSettings = await isar.appSettings.where().findFirst();
    if (existingSettings == null) {
      final settings = AppSettings()..fistLaunchDate = DateTime.now();
      await isar.writeTxn(() => isar.appSettings.put(settings));
    }
  }

  //Get first date of app startup
  Future<DateTime?> getFistLaunchDate() async {
    final settings = await isar.appSettings.where().findFirst();
    return settings?.fistLaunchDate;
  }

  /*
    C R U D O P E R A T I O N S
  */

  //LIST OF HABITS
  final List<Habit> currentHabits = [];

  //C R E A T E --add habit
  Future<void> addHabit(String habitName) async {
    //create a new habit
    final newHabit = Habit()..name = habitName;

    //save to database
    await isar.writeTxn(() => isar.habits.put(newHabit));

    //re-read from database and update UI
    readHabits();
  }

  //R E A D --read saved habits from db
  Future<void> readHabits() async {
    //fetch all habits from the database
    List<Habit> fetchedHabits = await isar.habits.where().findAll();

    //give to current habits
    currentHabits
      ..clear()
      ..addAll(fetchedHabits);

    //update UI
    notifyListeners();
  }

  //U P D A T E --check habit on and off
  Future<void> updateHabitCompletion(int id, bool isCompleted) async {
    //find the habit by id
    final habit = await isar.habits.get(id);
    //update the completion status
    if (habit != null) {
      await isar.writeTxn(() async {
        //if the habit is being marked as completed, add the current date to the completion dates
        if (isCompleted && !habit.completedDays.contains(DateTime.now())) {
          //today
          final today = DateTime.now();

          //add current date if its not already in the list
          habit.completedDays.add(
            DateTime(
              today.year,
              today.month,
              today.day,
            ),
          );
        }
        //if the habit is being marked as not completed, remove the current date from the completion dates
        else {
          //remove current date if its marked as not completed
          habit.completedDays.removeWhere(
            (date) => date.year == DateTime.now().year && date.month == DateTime.now().month && date.day == DateTime.now().day,
          );
        }
        //save the updated habit back to the database
        await isar.habits.put(habit);
      });
    }

    //re-read from database and update UI
    readHabits();
  }

  //U P D A T E --edit habit name
  Future<void> updateHabitName(int id, String newName) async {
    //find the habit by id
    final habit = await isar.habits.get(id);
    //update the name
    if (habit != null) {
      await isar.writeTxn(() async {
        habit.name = newName;
        //save update back to database
        await isar.habits.put(habit);
      });
    }
    //re-read from database and update UI
    readHabits();
  }

  //D E L E T E --delete habit
  Future<void> deleteHabit(int id) async {
    //perform delete operation
    await isar.writeTxn(() async {
      await isar.habits.delete(id);
    });

    //re-read from database and update UI
    readHabits();
  }
}
