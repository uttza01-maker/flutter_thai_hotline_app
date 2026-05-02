import 'package:flutter/material.dart';

class AboutUI extends StatefulWidget {
  const AboutUI({super.key});

  @override
  State<AboutUI> createState() => _AboutUIState();
}

class _AboutUIState extends State<AboutUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('ผู้จัดทำ'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E5BB0),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              // 1. รูปมหาลัย
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/images/p2.png',
                  width: 250,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, s) =>
                      const Icon(Icons.image, size: 100),
                ),
              ),
              const SizedBox(height: 10),
              // 2. ชื่อมหาลัย
              const Text('มหาวิทยาลัยเอเชียอาคเนย์',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E5BB0))),
              const SizedBox(height: 25),
              // 3. รูปผู้จัดทำ
              Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10)
                    ]),
                child: const CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage('assets/images/me.jpg')),
              ),
              const SizedBox(height: 20),
              // 4. ข้อมูล
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    _infoBox(
                        Icons.person, 'ชื่อ-นามสกุล', 'นาย ปิยพันธ์ คำมูล'),
                    _infoBox(Icons.email, 'อีเมล', 's6852d10038.sau.ac.th'),
                    _infoBox(Icons.school, 'สาขาวิชา', 'เทคโนโลยีและนวัตกรรม'),
                    _infoBox(Icons.business, 'คณะ', 'ศิลปศาสตร์และวิทยาศาสตร์'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoBox(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!)),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1E5BB0)),
          const SizedBox(width: 15),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: TextStyle(fontSize: 11, color: Colors.grey[600])),
            Text(value,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ]),
        ],
      ),
    );
  }
}
