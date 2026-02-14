import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  // WorldTime(location, flag, url)

  List<WorldTime> locations = [
    WorldTime("London", "uk.png", "Europe/London"),
    WorldTime("Athens", "greece.png", "Europe/Athens"),
    WorldTime("Berlin", "Germany.png", "Europe/Berlin"),
    WorldTime("Paris", "france.png", "Europe/Paris"),
    WorldTime("Nairobi", "kenya.png", "Africa/Nairobi"),
    WorldTime("Cairo", "Egypt.png", "Africa/Cairo"),
    WorldTime("Chicago", "usa.png", "America/Chicago"),
    WorldTime("New York", "usa.png", "America/New_york"),
    WorldTime("Seoul", "south_korea.png", "Asia/Seoul"),
    WorldTime("Jakarta", "indonesia.png", "Asia/jakarta"),
    WorldTime("Tokyo", "japan.png", "Asia/tokyo"),
    WorldTime("Sydney", "Australia.png", "Australia/Sydney"),
  ];

  void updateTime(int index) async {
    WorldTime city = locations[index];
    await city.setTime();

    // Navigate to home screen
    Navigator.pop(context, {
      "location": city.location,
      "flag": city.flag,
      "time": city.time,
      "isDayTime": city.isDayTime,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        title: Text("Choose a location", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: locations.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 4.0),
            child: Card(
              child: ListTile(
                onTap: () {
                  updateTime(index);
                },
                title: Text(locations[index].location),
                leading: CircleAvatar(
                  backgroundImage: AssetImage(
                    '../../assets/images/flags/${locations[index].flag}',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
