import 'dart:async';

import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Variables
  Map data = {};
  double timeFontSize = 60;

  @override
  Widget build(BuildContext context) {
    data = data.isNotEmpty
        ? data
        : ModalRoute.of(context)?.settings.arguments
                  as Map<dynamic, dynamic>? ??
              {};

    if (data["time"].length > 20) {
      timeFontSize = 15;
    }

    String bgImage = (data["isDayTime"]) ? "day.png" : "night.png";
    Color mainFontColor = (data["isDayTime"])
        ? Colors.black
        : const Color.fromARGB(255, 230, 230, 230);

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("../../assets/images/$bgImage"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 120, 0, 0),
            child: Column(
              children: [
                TextButton.icon(
                  onPressed: () async {
                    dynamic result = await Navigator.pushNamed(
                      context,
                      '/location',
                    );
                    setState(() {
                      data = {
                        "time": result["time"],
                        "location": result["location"],
                        "isDayTime": result["isDayTime"],
                        "flag": result["flag"],
                      };
                    });
                  },
                  icon: Icon(Icons.edit_location, color: mainFontColor),
                  label: Text(
                    "Edit Location",
                    style: TextStyle(color: mainFontColor),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data["location"],
                      style: TextStyle(
                        fontSize: 28,
                        letterSpacing: 2,
                        color: mainFontColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  data["time"],
                  style: TextStyle(
                    fontSize: timeFontSize,
                    color: mainFontColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
