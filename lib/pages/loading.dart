import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  void setupWorldTime() async {
    WorldTime city = WorldTime("Berlin", "germany.png", "Europe/Berlin");
    await city.setTime();
    Navigator.pushReplacementNamed(
      context,
      "/home",
      arguments: {
        "location": city.location,
        "flag": city.flag,
        "time": city.time,
        "isDayTime": city.isDayTime,
      },
    );
  }

  void initState() {
    super.initState();
    setupWorldTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: Center(child: SpinKitThreeInOut(color: Colors.white, size: 50)),
    );
  }
}
