import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUI extends StatefulWidget {
  const SubBHomeUI({super.key});

  @override
  State<SubBHomeUI> createState() => _SubBHomeUIState();
}

class _SubBHomeUIState extends State<SubBHomeUI> {
  final List<Map<String, String>> _items = const [
    {'name': 'เหตุด่วนเหตุร้าย',           'number': '191'},
    {'name': 'ศูนย์ปลอดภัยคมนาคม',        'number': '1356'},
    {'name': 'หน่วยแพทย์กู้ชีพ',          'number': '1554'},
    {'name': 'ศูนย์เอราวัณ',              'number': '1646'},
    {'name': 'เจ็บป่วยฉุกเฉิน',          'number': '1669'},
    {'name': 'ดับเพลิง',                  'number': '199'},
    {'name': 'สภากาชาดไทย',              'number': '1300'},
    {'name': 'กรมป้องกันและบรรเทาสาธารณภัย', 'number': '1784'},
    {'name': 'สายด่วนสุขภาพจิต',         'number': '1323'},
  ];

  Future<void> _call(String n) async {
    final uri = Uri(scheme: 'tel',
      path: n.replaceAll(' ', '').replaceAll('-', ''));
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
              Text('อุบัติเหตุ-เหตุฉุกเฉิน',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 120,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.image, color: Colors.grey, size: 40),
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.image,
                          color: Colors.grey, size: 22),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['name']!,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500)),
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