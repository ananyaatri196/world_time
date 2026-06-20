import 'package:http/http.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class WorldTime {

  String location;
  String time = '';
  String flag;
  String url;
  bool isDayTime = true;

  WorldTime({required this.location, required this.flag, required this.url});

  Future<void> getTime() async{

    try{
      Response response = await get(Uri.parse('https://timeapi.io/api/v1/timezone/zone?timeZone=$url'));
      Map data = jsonDecode(response.body);
      // print(data);
      String datetime = data['local_time'];
      // int offset = data['current_utc_offset_seconds'];
      String offset = (datetime.substring(26, datetime.length)).substring(1,3);
      // print(datetime);
      // print(offset);
      DateTime now = DateTime.parse(datetime);
      now = now.add(Duration(hours: int.parse(offset)));
      isDayTime = now.hour > 6 && now.hour < 20 ? true : false;
      time = DateFormat.jm().format(now);
    }
    catch(e){
      print('error: $e');
      time = 'could not get time. error!';
    }


  }

}

