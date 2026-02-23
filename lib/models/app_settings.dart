import 'package:isar/isar.dart';

//run the command "flutter pub run build_runner build"

part 'app_settings.g.dart';

@Collection()
class AppSettings {
  Id id = Isar.autoIncrement;
  DateTime? fistLaunchDate;
}
