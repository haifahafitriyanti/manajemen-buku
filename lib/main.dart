import 'package:flutter/material.dart';

import 'package:manajemen_buku/helper/session_manager.dart';
import 'package:manajemen_buku/pages/page_list_buku.dart';
import 'package:manajemen_buku/pages/page_login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Manajemen Buku",

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),

      home: FutureBuilder<bool>(
        future: SessionManager.isLogin(),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (snapshot.hasData && snapshot.data == true) {

            return FutureBuilder<Map<String, String?>>(
              future: SessionManager.getUserSession(),
              builder: (context, userSnapshot) {

                if (userSnapshot.connectionState ==
                    ConnectionState.waiting) {

                  return const Scaffold(
                    body: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return const PageListBuku();
              },
            );
          }

          return const PageLogin();
        },
      ),
    );
  }
}