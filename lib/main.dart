import 'package:flutter/material.dart';
import 'package:depo_app/login_page.dart';


void main() {
  runApp(const DepoUygulamasi());
}

class DepoUygulamasi extends StatelessWidget {
  const DepoUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Depo Yönetim Sistemi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, 
      ),
      home: const LoginPage(), 
    );
  }
}