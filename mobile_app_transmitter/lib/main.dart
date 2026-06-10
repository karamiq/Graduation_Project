import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:mobile_app_transmitter/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  runApp(const MyApp());
}
