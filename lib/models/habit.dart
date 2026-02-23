import 'package:isar/isar.dart';

//run the command "flutter pub run build_runner build" in the terminal to generate the code for the Isar database
part 'habit.g.dart';

@Collection()
class Habit {
  //habit id
  Id id = Isar.autoIncrement;

  //habit name
  late String name;

  //completed days
  late List<DateTime> completedDays = [
    //DateTime(year, month, day),
    //example: DateTime(2026, 1, 1),
    //DateTime(2026, 1, 2),
  ];
}
