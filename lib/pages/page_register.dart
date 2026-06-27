import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:manajemen_buku/pages/page_login.dart';
import 'package:manajemen_buku/services/api_service.dart';

class PageRegister extends StatefulWidget {
  const PageRegister({super.key});

  @override
  State<PageRegister> createState() => _PageRegisterState();
}

class _PageRegisterState extends State<PageRegister> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void register() async {
    if (_usernameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      _showSnackBar("Semua field harus diisi");
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(ApiService.urlRegister),
        body: {
          "username": _usernameController.text,
          "email": _emailController.text,
          "password": _passwordController.text,
        },
      );

      final data = jsonDecode(response.body);

      if (data["is_success"] == true) {

        if (!mounted) return;

        _showSnackBar(data["message"]);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const PageLogin(),
          ),
        );

      } else {
        _showSnackBar(data["message"]);
      }

    } catch (e) {
      _showSnackBar("Terjadi kesalahan : $e");
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              const SizedBox(height: 20),

              const Icon(
                Icons.person_add,
                size: 90,
                color: Colors.blue,
              ),

              const SizedBox(height: 25),

              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: register,
                  child: const Text("Register"),
                ),
              ),

              const SizedBox(height: 20),

              InkWell(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PageLogin(),
                    ),
                  );
                },
                child: const Text(
                  "Sudah punya akun? Login",
                  style: TextStyle(
                    color: Colors.blue,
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