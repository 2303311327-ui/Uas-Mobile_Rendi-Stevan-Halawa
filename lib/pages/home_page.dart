import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/berita_model.dart';
import 'detail_berita_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Berita> _homeBerita = [];
  bool _isLoading = true;

  Future<void> fetchLimitBerita() async {
    final url = Uri.parse('https://fakenews.squirro.com/news/sport');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          // Mengambil maksimal 5 data saja sesuai instruksi soal nomor 4
          _homeBerita = data.map((json) => Berita.fromJson(json)).take(5).toList();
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
    fetchLimitBerita();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home - Top 5 Berita')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _homeBerita.isEmpty
              ? const Center(child: Text('Gagal memuat data / Data Kosong'))
              : ListView.builder(
                  itemCount: _homeBerita.length,
                  itemBuilder: (context, index) {
                    final item = _homeBerita[index];
                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: const Icon(Icons.sports_soccer, size: 40, color: Colors.blue),
                        title: Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                        subtitle: Text(item.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailBeritaPage(berita: item),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}