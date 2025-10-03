import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutterproj/app/modules/home/controllers/home_controller.dart';
import 'package:flutterproj/app/modules/home/views/devicetile.dart';
import 'package:get/get.dart';

import '../../../models/Device.dart';
import '../../../models/reading.dart';

class Devicesscreen extends StatefulWidget {
  const Devicesscreen({super.key});

  @override
  State<Devicesscreen> createState() => _DevicesscreenState();
}

class _DevicesscreenState extends State<Devicesscreen> {
  List <Device>_devices=[];
  
  Reading?_lastReading;
   @override
  void initState() {
    super.initState();
    _loadLastReading();
  }
  HomeController controller=HomeController();
  Future<void> _loadLastReading() async {
    _lastReading = await controller.loadLastReading();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    final ble =controller;
    return Scaffold(appBar: AppBar(title:Text("")),
    
    
    body: Column(children: [
      ListTile(title: Text('reading'),
      subtitle: _lastReading==null?Text('${_lastReading!.systolic}/${_lastReading!.diastolic}bpm:${_lastReading!.pulse}',)
     : Text('${_lastReading!.systolic}/${_lastReading!.diastolic} bpm: ${_lastReading!.pulse}'),
            trailing: IconButton(
              icon: Icon(Icons.refresh),
              onPressed: _loadLastReading,
            ),   ),Divider(),
      Expanded(child: StreamBuilder<List<Device>>( stream: ble.scanForDevices(),builder: (context, snapshot) {
        final devices=snapshot.data??[];
     
      if(devices.isEmpty){return Center(child: Text('scanning'),);}
      return ListView(children: devices.map((d)=>DeviceTile(device:d,OnTap:(){})).toList(),);
      }, ))
    ],),
    );




  }
}