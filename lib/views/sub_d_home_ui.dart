import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUI extends StatefulWidget {
  const SubDHomeUI({super.key});

  @override
  State<SubDHomeUI> createState() => _SubDHomeUIState();
}

class _SubDHomeUIState extends State<SubDHomeUI> {
  final List<Map<String, String>> _items = const [
    {'name': 'การไฟฟ้านครหลวง', 'number': '0-2111-1111'},
    {'name': 'การไฟฟ้าส่วนภูมิภาค', 'number': '1333'},
    {'name': 'การไฟฟ้าฝ่ายผลิต', 'number': '1572'},
    {'name': 'การประปานครหลวง', 'number': '0-2888-8888'},
    {'name': 'การประปาส่วนภูมิภาค', 'number': '1662'},
    {'name': 'TRUE', 'number': '1242'},
    {'name': 'dtac', 'number': '1678'},
    {'name': 'AIS', 'number': '1175'},
    {'name': 'TOT', 'number': '1100'},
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
              Text('สาธารณูโภค',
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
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
