import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pertemuan9_firebase/login.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Beranda'
        ),
        actions: [
          IconButton(
            onPressed: () => LoginPage.logout(),
            icon: Icon(Icons.logout),
          )
        ],
      ),
      body: Center(
        child: Text('Selamat datang, ${user?.email ?? 'pengguna'}'),
      ),
    );
  }
}