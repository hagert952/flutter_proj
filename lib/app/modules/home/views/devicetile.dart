import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../models/Device.dart';

class DeviceTile extends StatelessWidget {
final Device device;
final VoidCallback OnTap;
  const DeviceTile({super.key,required this.device,required this.OnTap});
  @override
  Widget build(BuildContext context) {
    return ListTile(leading: Icon(
      Icons.devices
    ),
    
    title: Text(device.name)
    ,subtitle: Text(device.id),
    trailing: ElevatedButton(onPressed: OnTap, child: Text('pair')),
    );
  }
}