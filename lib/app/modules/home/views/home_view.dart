import 'package:flutter/material.dart';
import 'package:flutterproj/app/models/Device.dart';
import 'package:flutterproj/app/models/reading.dart';
import 'package:flutterproj/app/modules/home/views/devicesScreen.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {

    return Devicesscreen();}}