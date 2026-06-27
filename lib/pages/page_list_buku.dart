import 'package:flutter/material.dart';
import 'package:manajemen_buku/helper/session_manager.dart';
import 'package:manajemen_buku/models/model_buku.dart';
import 'package:manajemen_buku/pages/page_detail_buku.dart';
import 'package:manajemen_buku/pages/page_insert_buku.dart';
import 'package:manajemen_buku/pages/page_login.dart';
import 'package:manajemen_buku/services/api_service.dart';

class PageListBuku extends StatefulWidget {
  const PageListBuku({super.key});

  @override
  State<PageListBuku> createState() => _PageListBukuState();
}

class _PageListBukuState extends State<PageListBuku> {
  late Future<List<Datum>> futureBuku;

  List<Datum> _allBuku = [];
  List<Datum> _filteredBuku = [];

  final TextEditingController _searchCtrl = TextEditingController();

  String? username;
  String? email;
  String? id;
  String? tglDaftar;
  String? level;

  @override
  void initState() {
    super.initState();
    futureBuku = ApiService.getDataBuku();
    _loadUserData();
  }

  void _loadUserData() async {
    final userData = await SessionManager.getUserSession();

    setState(() {
      username = userData["username"];
      email = userData["email"];
      id = userData["id"];
      tglDaftar = userData["tgl_daftar"];
      level = userData["level"];
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearch(String keyword) {
    setState(() {
      if (keyword.isEmpty) {
        _filteredBuku = List.from(_allBuku);
      } else {
        _filteredBuku = _allBuku.where((buku) {
          return buku.judul
              .toLowerCase()
              .contains(keyword.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = level == "admin";

    return Scaffold(
      appBar: AppBar(
        title: Text(
          username != null
              ? "Selamat Datang $username"
              : "Daftar Buku",
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await SessionManager.logout();

              if (!mounted) return;

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const PageLogin(),
                ),
              );
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),

      body: FutureBuilder<List<Datum>>(
        future: futureBuku,
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (snapshot.hasData) {
            if (_allBuku.isEmpty) {
              _allBuku = snapshot.data!;
              _filteredBuku = List.from(_allBuku);
            }
          }

          return Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: _onSearch,
                  decoration: InputDecoration(
                    hintText: "Cari judul buku",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      _allBuku.clear();
                      futureBuku =
                          ApiService.getDataBuku();
                    });
                  },

                  child: ListView.builder(
                    itemCount: _filteredBuku.length,
                    itemBuilder: (context, index) {
                      return _buildItem(
                        _filteredBuku[index],
                        isAdmin,
                      );
                    },
                  ),
                ),
              )
            ],
          );
        },
      ),

      floatingActionButton: isAdmin
          ? FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const PageInsertBuku(),
            ),
          );
        },
        child: const Icon(Icons.add),
      )
          : null,
    );
  }

  Widget _buildItem(Datum buku, bool isAdmin) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      child: ListTile(

        leading: Image.network(
          ApiService.urlCover + buku.cover,
          width: 60,
          fit: BoxFit.cover,

          errorBuilder: (_, __, ___) {
            return const Icon(
              Icons.menu_book,
              size: 50,
            );
          },
        ),

        title: Text(buku.judul),

        subtitle: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text("Pengarang : ${buku.pengarang}"),
            Text("Tahun : ${buku.tahun}"),
            Text("Stok : ${buku.stok}"),
          ],
        ),

        trailing: isAdmin
            ? Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            IconButton(
              onPressed: () {
                // halaman edit
              },
              icon: const Icon(
                Icons.edit,
                color: Colors.orange,
              ),
            ),

            IconButton(
              onPressed: () {
                // hapus buku
              },
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          ],
        )
            : null,

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  PageDetailBuku(buku: buku),
            ),
          );
        },
      ),
    );
  }
}