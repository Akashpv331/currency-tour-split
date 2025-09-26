import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static late Box tripsBox;
  static late Box expensesBox;

  static Future<void> init() async {
    tripsBox = await Hive.openBox('trips');
    expensesBox = await Hive.openBox('expenses');
  }
}
