// To parse this JSON data, do
//
//     final bukuModel = bukuModelFromJson(jsonString);

import 'dart:convert';

BukuModel bukuModelFromJson(String str) => BukuModel.fromJson(json.decode(str));

String bukuModelToJson(BukuModel data) => json.encode(data.toJson());

class BukuModel {
  bool isSuccess;
  String message;
  List<Datum> data;

  BukuModel({
    required this.isSuccess,
    required this.message,
    required this.data,
  });

  factory BukuModel.fromJson(Map<String, dynamic> json) => BukuModel(
    isSuccess: json["is_success"],
    message: json["message"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "is_success": isSuccess,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String id;
  String judul;
  String pengarang;
  String tahun;
  String stok;
  String cover;

  Datum({
    required this.id,
    required this.judul,
    required this.pengarang,
    required this.tahun,
    required this.stok,
    required this.cover,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    judul: json["judul"],
    pengarang: json["pengarang"],
    tahun: json["tahun"],
    stok: json["stok"],
    cover: json["cover"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "judul": judul,
    "pengarang": pengarang,
    "tahun": tahun,
    "stok": stok,
    "cover": cover,
  };
}
