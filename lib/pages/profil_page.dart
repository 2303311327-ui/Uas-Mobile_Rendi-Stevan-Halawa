import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Mahasiswa')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Card(
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "IDENTITAS MAHASISWA",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.badge),
                        title: Text("Nama : Rendi Stevan Halawa"),
                      ),
                      ListTile(
                        leading: Icon(Icons.numbers),
                        title: Text("NIM : 2303311327"),
                      ),
                      ListTile(
                        leading: Icon(Icons.school),
                        title: Text("Prodi : S-1 Informatika"),
                      ),
                      ListTile(
                        leading: Icon(Icons.account_balance),
                        title: Text("Universitas Satya Terra Bhinneka"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}