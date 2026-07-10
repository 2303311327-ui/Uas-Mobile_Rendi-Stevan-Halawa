import 'package:flutter/material.dart';
import '../models/berita_model.dart';

class DetailBeritaPage extends StatelessWidget {
  final Berita berita;

  const DetailBeritaPage({super.key, required this.berita});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Berita')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              berita.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Diterbitkan pada: ${berita.date ?? 'Tidak Ada Tanggal'}",
              style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
            const Divider(height: 30, thickness: 2),
            const SizedBox(height: 10),
            Text(
              berita.body,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}