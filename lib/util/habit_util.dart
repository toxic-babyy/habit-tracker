//given a habit list of completed days
//check if the habit is completed today
import 'package:habit_tracker/models/habit.dart';

bool isHabitCompletedToday(List<DateTime> completedDays) {
  //get current date
  final today = DateTime.now();

  //check if the habit is completed today
  return completedDays.any(
    (date) => date.year == today.year && date.month == today.month && date.day == today.day,
  );
}

//prep the habit list for heat map calendar
Map<DateTime, int> prepHeatMapDataset(List<Habit> habits) {
  Map<DateTime, int> dataset = {};

  for (var habit in habits) {
    for (var date in habit.completedDays) {
      //normilize the date (remove time component)
      final normalizedDate = DateTime(date.year, date.month, date.day);

      //if the date is already in the dataset, increment the count, otherwise add it with a count of 1
      if (dataset.containsKey(normalizedDate)) {
        dataset[normalizedDate] = dataset[normalizedDate]! + 1;
      } else {
        //if the date is not in the dataset, add it with a count of 1
        dataset[normalizedDate] = 1;
      }
    }
  }
  return dataset;
}
