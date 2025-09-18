import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:game_getx_flutter/screen/game_screen.dart';
import 'package:game_getx_flutter/services/preferences_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar Hive
  await Hive.initFlutter();
  
  // Inicializar el servicio de preferencias
  final PreferencesService preferencesService = PreferencesService();
  await preferencesService.init();
  Get.put(preferencesService);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Game GetX Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
