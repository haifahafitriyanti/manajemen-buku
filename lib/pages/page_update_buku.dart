import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:manajemen_buku/models/model_buku.dart';
import 'package:manajemen_buku/pages/page_list_buku.dart';
import 'package:manajemen_buku/services/api_service.dart';

class PageUpdateBuku extends StatefulWidget {
  final Datum buku;

  const PageUpdateBuku({
    super.key,
    required this.buku,
  });

  @override
  State<PageUpdateBuku> createState() => _PageUpdateBukuState();
}

class _PageUpdateBukuState extends State<PageUpdateBuku> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController judulController;
  late TextEditingController pengarangController;
  late TextEditingController tahunController;
  late TextEditingController stokController;

  @override
  void initState() {
    super.initState();

    judulController =
        TextEditingController(text: widget.buku.judul);

    pengarangController =
        TextEditingController(text: widget.buku.pengarang);

    tahunController =
        TextEditingController(text: widget.buku.tahun);

    stokController =
        TextEditingController(text: widget.buku.stok);
  }

  Future<void> updateBuku() async {

    try {

      final response = await http.post(
        Uri.parse(ApiService.urlUpdateBuku),
        body: {
          "id": widget.buku.id,
          "judul": judulController.text,
          "pengarang": pengarangController.text,
          "tahun": tahunController.text,
          "stok": stokController.text,
        },
      );

      final data = jsonDecode(response.body);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(data["message"]),
        ),
      );

      if (data["is_success"] == true) {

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
  void dispose() {
    judulController.dispose();
    pengarangController.dispose();
    tahunController.dispose();
    stokController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Edit Buku"),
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
                  decoration: const InputDecoration(
                    labelText: "Judul Buku",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Judul wajib diisi" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: pengarangController,
                  decoration: const InputDecoration(
                    labelText: "Pengarang",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Pengarang wajib diisi" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: tahunController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Tahun Terbit",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Tahun wajib diisi" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: stokController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Stok",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Stok wajib diisi" : null,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(

                    onPressed: () {

                      if (_formKey.currentState!.validate()) {

                        updateBuku();

                      }

                    },

                    child: const Text("UPDATE"),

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