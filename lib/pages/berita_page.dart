import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/berita_model.dart';
import 'detail_berita_page.dart';

class BeritaPage extends StatefulWidget {
  const BeritaPage({super.key});

  @override
  State<BeritaPage> createState() => _BeritaPageState();
}

class _BeritaPageState extends State<BeritaPage> {
  List<Berita> _allBerita = [];
  bool _isLoading = true;

  Future<void> fetchAllBerita() async {
    final url = Uri.parse('https://fakenews.squirro.com/news/sport');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          // Mengambil keseluruhan data berita sesuai soal nomor 4 & 6
          _allBerita = data.map((json) => Berita.fromJson(json)).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchAllBerita();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Semua Berita Olahraga')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _allBerita.isEmpty
              ? const Center(child: Text('Gagal mengambil data dari API'))
              : ListView.builder(
                  itemCount: _allBerita.length,
                  itemBuilder: (context, index) {
                    final item = _allBerita[index];
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text('${index + 1}'),
                      ),
                      title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(item.body, maxLines: 1, overflow: TextOverflow.ellipsis),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        // Navigasi ke halaman detail saat diklik (Soal nomor 5)
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailBeritaPage(berita: item),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}