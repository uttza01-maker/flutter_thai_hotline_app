import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/hotline.dart';
import '../data/hotline_model.dart';

class SubAHomeUI extends StatefulWidget {
  const SubAHomeUI({super.key});

  @override
  State<SubAHomeUI> createState() => _SubAHomeUIState();
}

class _SubAHomeUIState extends State<SubAHomeUI> {
  // ดึงหมวดเดินทาง
  final List<HotlineModel> items = HotlineData.getByCategory('เดินทาง');

  Future<void> _makeCall(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final hotline = items[index];
          return _buildHotlineCard(hotline);
        },
      ),
    );
  }

  Widget _buildHotlineCard(HotlineModel hotline) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                hotline.image,
                width: 60,
                height: 60,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.image_not_supported,
                    size: 50,
                    color: Colors.grey),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotline.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(hotline.description,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      maxLines: 1),
                  const SizedBox(height: 4),
                  Text(hotline.number,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.red)),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _makeCall(hotline.number),
              child: const CircleAvatar(
                radius: 20,
                backgroundColor: Colors.red,
                child: Icon(Icons.phone, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
