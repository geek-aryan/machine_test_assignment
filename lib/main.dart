import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:machine_test_assignment/firebase_options.dart';
import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'core/storage/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await StorageService.init();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final isLoggedIn = FirebaseAuth.instance.currentUser != null;
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Production GetX App",
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.login,
      getPages: AppPages.routes,
    );
  }
}
