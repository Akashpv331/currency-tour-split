import 'package:splitter_app/controller/storage.dart';


class TripController {
  static List getTrips() {
    return StorageService.tripsBox.values.toList();
  }

  static void addTrip(String name, String destination) {
    StorageService.tripsBox.add({
      "name": name,
      "destination": destination,
    });
  }

  static void deleteTrip(int index) {
    StorageService.tripsBox.deleteAt(index);
  }
}
