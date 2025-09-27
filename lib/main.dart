import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expence_app/CustomBottomNav.dart';
import 'package:expence_app/controllars/NotificationController.dart';
import 'package:expence_app/controllars/TransactionControllar.dart';
import 'package:expence_app/pages/SplashScreen%20.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

// ✅ Hive wali class alias ke saath import karo
import 'package:expence_app/models/transaction_hive.dart' as hive_model;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Hive.initFlutter();

  Hive.registerAdapter(hive_model.TransactionAdapter());
  await Hive.openBox<hive_model.Transaction>('guest_transactions');

  Get.put(TransactionController());
    Get.put(NotificationController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
