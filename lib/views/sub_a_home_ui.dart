import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUI extends StatefulWidget {
  const SubAHomeUI({super.key});

  @override
  State<SubAHomeUI> createState() => _SubAHomeUIState();
}

class _SubAHomeUIState extends State<SubAHomeUI> {
  final List<Map<String, String>> _items = const [
    {
      'name': 'ข้อมูลจราจร',
      'number': '1197',
      'image': 'assets/images/traffic.png'
    },
    {
      'name': 'ตำรวจทางหลวง',
      'number': '1193',
      'image': 'assets/images/highway_police.png'
    },
    {
      'name': 'ตำรวจท่องเที่ยว',
      'number': '1155',
      'image': 'assets/images/tourist_police.png'
    },
    {
      'name': 'เส้นทางบนทางด่วน',
      'number': '1543',
      'image': 'assets/images/expressway.png'
    },
    {'name': 'ขสมก.', 'number': '184', 'image': 'assets/images/bus.png'},
    {
      'name': 'กรมการขนส่งทางบก',
      'number': '1584',
      'image': 'assets/images/transport.png'
    },
    {
      'name': 'การรถไฟแห่งประเทศไทย',
      'number': '1690',
      'image': 'assets/images/train.png'
    },
    {'name': 'บขส.', 'number': '1490', 'image': 'assets/images/bkk_bus.png'},
    {'name': 'กรมทางหลวง', 'number': '1586', 'image': 'assets/images/road.png'},
  ];

  Future<void> _call(String n) async {
    final uri =
        Uri(scheme: 'tel', path: n.replaceAll(' ', '').replaceAll('-', ''));
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: const Column(
            children: [
              Text('สายด่วน',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('การเดินทาง',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        // Banner
        Container(
          width: double.infinity,
          height: 120,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/images/เครื่องบิน.png',
              width: double.infinity,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: Colors.grey[300]!),
                ),
                elevation: 0,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.asset(
                          item['image']!,
                          width: 44,
                          height: 44,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['name']!,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w500)),
                            Text(item['number']!,
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.phone_outlined,
                            color: Colors.grey, size: 22),
                        onPressed: () => _call(item['number']!),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
