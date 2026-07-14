import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:manajemen_buku/helper/session_manager.dart';
import 'package:manajemen_buku/pages/page_list_buku.dart';
import 'package:manajemen_buku/pages/page_register.dart';
import 'package:manajemen_buku/services/api_service.dart';

class PageLogin extends StatefulWidget {
  const PageLogin({super.key});

  @override
  State<PageLogin> createState() => _PageLoginState();
}

class _PageLoginState extends State<PageLogin> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void login() async {
    if (_usernameController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      _showSnackBar("Semua field harus diisi");
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(ApiService.urlLogin),
        body: {
          "username": _usernameController.text,
          "password": _passwordController.text,
        },
      );

      final data = jsonDecode(response.body);

      if (data['is_success'] == true) {

        // Simpan session user
        await SessionManager.saveUserSession(data['data']);

        if (!mounted) return;

        _showSnackBar(data['message']);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const PageListBuku(),
          ),
        );
      } else {
        _showSnackBar(data['message']);
      }
    } catch (e) {
      _showSnackBar(
        "Terjadi kesalahan saat login : $e",
      );
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        title: const Text("Login"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 60),

            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.pinkAccent,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.pinkAccent,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: login,
                child: const Text("Login"),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PageRegister(),
                    ),
                  );
                },
                child: const Text(
                  "Belum punya akun? Register",
                  style: TextStyle(
                    color: Colors.blue,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}