import 'package:flutter/material.dart';
import 'package:splitter_app/controller/trip_controller.dart';

class TripScreen extends StatefulWidget {
  const TripScreen({super.key});

  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> {
  final nameCtrl = TextEditingController();
  final destCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final trips = TripController.getTrips();

    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("Trips"))),
      body: ListView.builder(
        itemCount: trips.length,
        itemBuilder: (context, i) {
          final t = trips[i];
          return ListTile(
            title: Text(t["name"]),
            subtitle: Text(t["destination"]),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                TripController.deleteTrip(i);
                setState(() {});
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Add Trip"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Trip Name")),
                  TextField(controller: destCtrl, decoration: const InputDecoration(labelText: "Destination")),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    TripController.addTrip(nameCtrl.text, destCtrl.text);
                    nameCtrl.clear();
                    destCtrl.clear();
                    setState(() {});
                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                )
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
