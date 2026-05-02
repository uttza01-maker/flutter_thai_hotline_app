import 'package:flutter/material.dart';
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_c_home_ui.dart';
import 'sub_d_home_ui.dart';
import 'about_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const SubAHomeUI(),
    const SubBHomeUI(),
    const SubCHomeUI(),
    const SubDHomeUI(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('สายด่วน THAILAND'),
        centerTitle: true,
        backgroundColor: Colors.blue, // เปลี่ยนสี AppBar เป็นสีน้ำเงิน
        foregroundColor: Colors.white, // เปลี่ยนสีตัวอักษรเป็นสีขาว
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUI()),
              );
            },
          )
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.blue, // สีของเมนูที่ถูกเลือก
        unselectedItemColor: Colors.grey, // สีของเมนูที่ไม่ถูกเลือก
        showSelectedLabels: true,
        showUnselectedLabels: true,
        // --- ใช้ ImageIcon เพื่อนำไอคอนที่คุณส่งมามาแสดงแทน Material Icon ---
        items: const [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icon/traval.png'), size: 24),
            label: 'เดินทาง',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icon/emer.png'), size: 24),
            label: 'ฉุกเฉิน',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icon/bank.png'), size: 24),
            label: 'ธนาคาร',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icon/utilitiers.png'), size: 24),
            label: 'สาธารณูปโภค',
          ),
        ],
      ),
    );
  }
}
