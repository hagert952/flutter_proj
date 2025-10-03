import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutterproj/app/models/Device.dart';
import 'package:flutterproj/app/models/reading.dart';
import 'package:flutterproj/app/modules/home/controllers/home_controller.dart';

class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key});

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
 
Reading?_reading;
bool _loading=false;String?_error;
 Future <void>_startReading(Device device)async{
  setState(() {
    _loading=true;
    _error=null;
  });
  final ble=HomeController();
  try {
    final r=await ble.readBloodPressure(device);
   
      setState(() {
        _reading=r;
      });
      HomeController controller=HomeController();
      await controller.saveLastReading(r);

  } catch (e) {
    
  }finally{
    setState(() {
      _loading=false;
    });
  }
 }
 
  @override
  Widget build(BuildContext context) {
    final device =ModalRoute.of(context)!.settings.arguments as Device;
    return  Scaffold(appBar: AppBar(title:Text('reading') ,),
    body: Padding(padding: const EdgeInsets.all(16)
    
    ,child: Column(
      children: [Text('Device:${device.name}')
      ,SizedBox(height: 20,),
      if(_reading!=null)
      Column(children: [Text('Systolic${_reading!.systolic}')
      ,Text('diastolic${_reading!.diastolic}')
      ,Text('pulse${_reading!.pulse}')
      ],),if(_error!=null)Text(_error!,style: TextStyle(color: Colors.red),)
     ,SizedBox(height: 20,)
     ,
     ElevatedButton(onPressed: _loading?null:()=>_startReading(device), child: Text('reading'))
      ],
    )));
  
    
  }
}