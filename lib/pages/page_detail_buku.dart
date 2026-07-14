import 'package:flutter/material.dart';

import 'package:manajemen_buku/models/model_buku.dart';
import 'package:manajemen_buku/services/api_service.dart';

class PageDetailBuku extends StatelessWidget {
  final Datum buku;

  const PageDetailBuku({
    super.key,
    required this.buku,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Buku",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              ApiService.urlCover + buku.cover,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,

              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 280,
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(
                      Icons.menu_book,
                      size: 80,
                      color: Colors.grey,
                    ),
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    buku.judul,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Card(
                    elevation: 5,
                    color: Colors.pink.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [

                          ListTile(
                            leading: const Icon(Icons.person),
                            title: const Text("Pengarang"),
                            subtitle: Text(buku.pengarang),
                          ),

                          const Divider(),

                          ListTile(
                            leading: const Icon(Icons.calendar_month),
                            title: const Text("Tahun Terbit"),
                            subtitle: Text(buku.tahun),
                          ),

                          const Divider(),

                          ListTile(
                            leading: const Icon(Icons.inventory_2),
                            title: const Text("Stok"),
                            subtitle: Text("${buku.stok} Buku"),
                          ),

                        ],
                      ),
                    ),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}