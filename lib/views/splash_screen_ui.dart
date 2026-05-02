import 'package:flutter/material.dart';
import 'dart:async';
import 'home_ui.dart';

class SplashScreenUI extends StatefulWidget {
  const SplashScreenUI({super.key});

  @override
  State<SplashScreenUI> createState() => _SplashScreenUIState();
}

class _SplashScreenUIState extends State<SplashScreenUI> {
  @override
  void initState() {
    super.initState();
    // หน่วงเวลา 3 วินาทีแล้วไปหน้า HomeUI
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeUI()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // --- พื้นหลัง ---
          Positioned.fill(
            child: Image.asset(
              'images/im4.png',
              fit: BoxFit.cover,
            ),
          ),
          // --- เนื้อหา ---
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- ใช้รูปหลัก (w2.png) เป็นโลโก้แอป ---
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.blue.shade100, width: 2),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.blue.withOpacity(0.1),
                          spreadRadius: 10,
                          blurRadius: 20),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'images/images1.png',
                      width: 150,
                      height: 150,
                      fit: BoxFit
                          .contain, // ใช้ BoxFit.contain เพื่อให้โลโก้ไม่บิดเบี้ยว
                      errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.phone_in_talk,
                          size: 100,
                          color: Colors.blue),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // --- ข้อความชื่อแอป ---
                const Text(
                  'THAI HOTLINE APP',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                      letterSpacing: 1.5),
                ),
                const Text('สายด่วนประเทศไทย',
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 50),

                // --- สัญลักษณ์โหลด ---
                const CircularProgressIndicator(color: Colors.blue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
