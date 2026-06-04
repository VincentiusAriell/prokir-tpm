import 'package:flutter/material.dart';

const List<Map<String, String>> _wisataData = [
  {
    'id': '1',
    'title': 'Candi Borobudur',
    'subtitle': 'Magelang, Jawa Tengah',
  },
  {
    'id': '2',
    'title': 'Desa Nglanggeran',
    'subtitle': 'Gunungkidul, Yogyakarta',
  },
  {
    'id': '3',
    'title': 'Pantai Parangtritis',
    'subtitle': 'Bantul, Yogyakarta',
  },
  {
    'id': '4',
    'title': 'Kebun Teh Lawang',
    'subtitle': 'Malang, Jawa Timur',
  },
];

class WisataListScreen extends StatelessWidget {
  const WisataListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Wisata'),
        backgroundColor: const Color(0xFF2D5016),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _wisataData.length,
        itemBuilder: (context, index) {
          final item = _wisataData[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Container(
                width: 80,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Icon(Icons.image, color: Color(0xFF8A7A4F)),
                ),
              ),
              title: Text(item['title'] ?? ''),
              subtitle: Text(item['subtitle'] ?? ''),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Dipilih: ${item['title']}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
