import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutterproj/app/models/Device.dart';
import 'package:flutterproj/app/modules/home/controllers/home_controller.dart';

class Pairingscreen extends StatefulWidget {
  const Pairingscreen({super.key});

  @override
  State<Pairingscreen> createState() => _PairingscreenState();
}

class _PairingscreenState extends State<Pairingscreen> {
 
 bool _isPairing=false;
 String ?_status;
 bool _paired=false;
 Future <void>_startPairing(Device device)async{
  setState(() {
    _isPairing=true;
    _status=null;
    _paired=false;
  });
  final ble=HomeController();
  try {
    final ok=await ble.pair(device);
    if(ok){
      setState(() {
        _paired=true;
        _status='Paired successfully';
      });
      await Future .delayed
(Duration (milliseconds: 600));
Navigator.pushReplacementNamed(context, '/reading',arguments: device);
    }else{setState(() {
      _status='pairing failed';
    });}
  } catch (e) {
    
  }finally{
    setState(() {
      _isPairing=false;
    });
  }
 }
 
  @override
  Widget build(BuildContext context) {
    final device =ModalRoute.of(context)!.settings.arguments as Device;
    return  Scaffold(appBar: AppBar(title:Text('pairing') ,),
    body: Padding(padding: const EdgeInsets.all(16)
    
    ,child: Column(children: [Text('pairing with${device.name}')
    ,SizedBox(height: 20,),
    if(_isPairing)
CircularProgressIndicator(),
if(_status!=null)Text(_status!),
SizedBox(height: 20,),ElevatedButton(onPressed: _isPairing?null:()=>_startPairing(device), child: Text('start pairing')) 
   ,if(!_isPairing&&!_paired)TextButton(onPressed: ()=>_startPairing(device), child: Text('Retry'))
    ],),
    ),
  
    );
  }
}