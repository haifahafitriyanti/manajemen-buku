import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'package:manajemen_buku/pages/page_list_buku.dart';
import 'package:manajemen_buku/services/api_service.dart';

class PageInsertBuku extends StatefulWidget {
  const PageInsertBuku({super.key});

  @override
  State<PageInsertBuku> createState() => _PageInsertBukuState();
}

class _PageInsertBukuState extends State<PageInsertBuku> {

  final TextEditingController judulController = TextEditingController();
  final TextEditingController pengarangController = TextEditingController();
  final TextEditingController tahunController = TextEditingController();
  final TextEditingController stokController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  File? _cover;
  final ImagePicker _picker = ImagePicker();

  Future<void> _getImage(ImageSource source) async {

    final XFile? pickedFile =
    await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _cover = File(pickedFile.path);
      });
    }
  }

  void pilihGambar() {

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Pilih Cover"),

          actions: [

            ElevatedButton(
              onPressed: () {
                _getImage(ImageSource.gallery);
                Navigator.pop(context);
              },
              child: const Text("Galeri"),
            ),

            ElevatedButton(
              onPressed: () {
                _getImage(ImageSource.camera);
                Navigator.pop(context);
              },
              child: const Text("Kamera"),
            ),

          ],
        );
      },
    );
  }

  Future<void> insertBuku() async {

    try {

      final request = http.MultipartRequest(
        "POST",
        Uri.parse(ApiService.urlInsertBuku),
      );

      request.fields["judul"] = judulController.text;
      request.fields["pengarang"] = pengarangController.text;
      request.fields["tahun"] = tahunController.text;
      request.fields["stok"] = stokController.text;

      request.files.add(
        await http.MultipartFile.fromPath(
          "cover",
          _cover!.path,
        ),
      );

      final response = await request.send();

      final result =
      await http.Response.fromStream(response);

      if (result.statusCode == 200) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Data berhasil ditambahkan"),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const PageListBuku(),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        title: const Text("Tambah Buku"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: SingleChildScrollView(

          child: Form(

            key: _formKey,

            child: Column(

              children: [

                TextFormField(
                  controller: judulController,
                  decoration: InputDecoration(
                    labelText: "Judul Buku",
                    prefixIcon: const Icon(
                      Icons.book,
                      color: Colors.pinkAccent,
                    ),
                    filled: true,
                    fillColor: Colors.pink.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Judul wajib diisi" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: pengarangController,
                  decoration: InputDecoration(
                    labelText: "Pengarang",
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Colors.pinkAccent,
                    ),
                    filled: true,
                    fillColor: Colors.pink.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Pengarang wajib diisi" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: tahunController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Tahun Terbit",
                    prefixIcon: const Icon(
                      Icons.calendar_month,
                      color: Colors.pinkAccent,
                    ),
                    filled: true,
                    fillColor: Colors.pink.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Tahun wajib diisi" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: stokController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Stok",
                    prefixIcon: const Icon(
                      Icons.inventory,
                      color: Colors.pinkAccent,
                    ),
                    filled: true,
                    fillColor: Colors.pink.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Stok wajib diisi" : null,
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pinkAccent,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: pilihGambar,
                    child: const Text("Pilih Cover"),
                  ),
                ),

                const SizedBox(height: 15),

                _cover != null
                    ? Image.file(
                  _cover!,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                )
                    : const Text("Cover belum dipilih"),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (_cover == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Pilih cover terlebih dahulu"),
                            ),
                          );
                          return;
                        }

                        insertBuku();
                      }
                    },
                    child: const Text(
                      "SIMPAN",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}