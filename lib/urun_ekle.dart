import 'package:flutter/material.dart';
import 'urun.dart';

class UrunEklePage extends StatefulWidget {
  const UrunEklePage({super.key});

  @override
  State<UrunEklePage> createState() => _UrunEklePageState();
}

class _UrunEklePageState extends State<UrunEklePage> {
  final TextEditingController _adController = TextEditingController();
  final TextEditingController _fiyatController = TextEditingController();
  final TextEditingController _kategoriController = TextEditingController();

  void _kaydet() {
    final ad = _adController.text.trim();
    final fiyat = double.tryParse(_fiyatController.text.trim()) ?? 0;
    final kategori = _kategoriController.text.trim();
    if (ad.isEmpty || kategori.isEmpty) return;
    final urun = Urun(ad: ad, fiyat: fiyat, kategori: kategori);
    Navigator.pop(context, urun);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ürün Ekle')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _adController,
              decoration: const InputDecoration(labelText: 'Ad'),
            ),
            TextField(
              controller: _fiyatController,
              decoration: const InputDecoration(labelText: 'Fiyat'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _kategoriController,
              decoration: const InputDecoration(labelText: 'Kategori'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _kaydet,
              child: const Text('Ekle'),
            )
          ],
        ),
      ),
    );
  }
}
