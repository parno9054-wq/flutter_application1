import 'dart:io';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String nama;
  final String email;
  final String umur;
  final String gender;
  final String status;
  final List<String> hobi;
  final File? image;

  const ResultPage({
    Key? key,
    required this.nama,
    required this.email,
    required this.umur,
    required this.gender,
    required this.status,
    required this.hobi,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 194, 196, 195),
      appBar: AppBar(
        title: const Text('Hasil Input'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 108, 240, 227),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          // ✅ Bisa discroll
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Card(
              elevation: 10,
              margin: const EdgeInsets.all(8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(
                      Icons.assignment_turned_in,
                      size: 70,
                      color: const Color.fromARGB(255, 64, 51, 245),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Data yang Anda Masukkan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 0, 33, 105),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ✅ Jika ada gambar, tampilkan
                    if (image != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          image!,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),

                    const SizedBox(height: 20),
                    ListTile(
                      leading: const Icon(Icons.person,
                          color: Color.fromARGB(255, 69, 247, 69)),
                      title: const Text('Nama Lengkap'),
                      subtitle: Text(nama),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.email,
                          color: Color.fromARGB(255, 69, 247, 69)),
                      title: const Text('Email'),
                      subtitle: Text(email),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.cake, color: Colors.teal),
                      title: const Text('Umur'),
                      subtitle: Text('$umur tahun'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.wc, color: Colors.teal),
                      title: const Text('Jenis Kelamin'),
                      subtitle: Text(gender),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.school, color: Colors.teal),
                      title: const Text('Status Mahasiswa'),
                      subtitle: Text(status),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.favorite, color: Colors.teal),
                      title: const Text('Hobi'),
                      subtitle: Text(
                        hobi.isNotEmpty
                            ? hobi.join(', ')
                            : 'Tidak ada hobi yang dipilih',
                      ),
                    ),
                    const SizedBox(height: 30),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 50, 200, 238),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali ke Form'),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
