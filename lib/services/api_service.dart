import 'package:http/http.dart' as http;
import 'package:manajemen_buku/models/model_buku.dart';

class ApiService {

  /// Ganti dengan IP Laptop/PC masing-masing
  static const String baseUrl = "http://172.20.10.3/buku_api";

  /// Folder Cover
  static const String urlCover = "$baseUrl/cover/";

  /// ==========================
  /// AUTH
  /// ==========================

  static const String urlRegister = "$baseUrl/register.php";
  static const String urlLogin = "$baseUrl/login.php";

  /// ==========================
  /// BUKU
  /// ==========================

  static const String urlGetBuku = "$baseUrl/get_buku.php";
  static const String urlInsertBuku = "$baseUrl/insert_buku.php";
  static const String urlUpdateBuku = "$baseUrl/update_buku.php";
  static const String urlDeleteBuku = "$baseUrl/delete_buku.php";

  /// ==========================
  /// GET DATA BUKU
  /// ==========================

  static Future<List<Datum>> getDataBuku() async {

    final response = await http.get(Uri.parse(urlGetBuku));

    if (response.statusCode == 200) {
      return bukuModelFromJson(response.body).data;
    } else {
      throw Exception("Gagal mengambil data buku");
    }
  }
}