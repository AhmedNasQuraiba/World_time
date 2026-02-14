import 'package:http/http.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class WorldTime {
  String location = ""; // location name for UI
  String time = ""; // time displayed for UI
  String flag = ""; // file url for local flag asset
  String url = ""; // location url for api endpoint
  bool isDayTime = true; // if the time is within day or night

  WorldTime(this.location, this.flag, this.url);

  Future<void> setTime() async {
    // make http request
    try {
      Response response = await get(
        Uri.parse("https://time.now/developer/api/timezone/$url"),
      );

      // creating JSON and fetching its data
      Map data = jsonDecode(response.body);

      String datetime = data["datetime"];
      String offset = data["utc_offset"];
      offset = offset.substring(1, 3);

      // creating datetime object
      DateTime now = DateTime.parse(datetime);
      now = now.add(Duration(hours: int.parse(offset)));

      // set the time and bool properties
      isDayTime = (now.hour > 6 && now.hour < 18) ? true : false;
      time = DateFormat.jm().format(now);
    } catch (e) {
      time =
          "Couldn't get time for ${url.substring(url.indexOf("/") + 1)} in ${url.substring(0, url.indexOf("/"))}";
    }
  }
}
