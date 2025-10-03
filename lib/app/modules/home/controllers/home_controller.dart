import 'dart:async';
import 'dart:convert';

import 'package:flutterproj/app/models/Device.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../models/reading.dart';
  abstract class IBleService{
    Stream <List<Device >>scanForDevices();
    Future <bool>pair(Device device);
    Future<Reading>readCloodPresure(Device device);
  }
class HomeController extends GetxController {
  //TODO: Implement HomeController
final _controller=StreamController<List<Device>>.broadcast();
@override
Stream<List<Device>> scanForDevices(){
  Future.delayed(Duration(microseconds: 500),()
  {_controller.add([
    Device(id: "342", name: 'ncekjc'),
    Device(id: "342", name: 'ncekjc'),
    Device(id: "342", name: 'ncekjc'),

  ]);
  });
  return _controller.stream;
}
// Future .delayed()
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }
@override
Future<bool>pair(Device device)async{
  await Future.delayed(Duration (seconds: 2));
  if(device.id=="ncekjc"){
    return Future.value(false);
  }return Future.value(true);
}
static const _KeyLastReading='last_reading';
Future<void> saveLastReading(Reading r)async{
  final prefs=await SharedPreferences.getInstance();
  await prefs.setString(_KeyLastReading,jsonEncode(r.toJson()));
}
Future <Reading?>loadLastReading()async{
  final prefs=await SharedPreferences.getInstance();
  final s=prefs.getString(_KeyLastReading);
if(s==null)return null;
return Reading .fromJson(Map<String,dynamic>.from(jsonDecode(s)));  
}


  @override

Future <Reading>readBloodPressure(Device device)async{
  await Future .delayed(Duration(seconds: 2));
final reading=Reading(systolic:120+(device.id.hashCode) 
, diastolic: 75+(device.id.hashCode%10), pulse: 72+(device.id.hashCode%6));
return reading;

}

@override
  void dispose() {
    // TODO: implement dispose
    _controller.close();
    super.dispose();
  }


  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
