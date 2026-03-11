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
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'สายด่วน THAILAND',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),
            const Text(
              'ผู้จัดทำ',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            // โลโก้มหาวิทยาลัย
            Container(
              width: 120,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.image, color: Colors.grey, size: 40),
            ),
            const SizedBox(height: 8),
            const Text(
              'มหาวิทยาลัยเอเชียอาคเนย์',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            // รูปโปรไฟล์
            CircleAvatar(
              radius: 52,
              backgroundColor: Colors.grey[300],
              child: const Icon(Icons.person, size: 52, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            // ข้อมูล
            const _InfoBlock(label: 'รหัสนักศึกษา', value: 's6619410025'),
            const _InfoBlock(
                label: 'ชื่อ-สกุลนักศึกษา', value: 'นาย ธรรมโชติ พฤกษ์ปัทมา'),
            const _InfoBlock(
                label: 'อีเมล์นักศึกษา', value: 'bkbk22@hotmail.com'),
            const _InfoBlock(label: 'ชื่อสาขาวิชา', value: 'วิศวกรรม'),
            const _InfoBlock(label: 'ชื่อคณะ', value: 'คอมพิวเตอร์'),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String label;
  final String value;

  const _InfoBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
