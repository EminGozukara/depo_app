import 'package:flutter/material.dart';
import 'urun.dart';
import 'urun_listesi.dart';
import 'urun_ekle.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Urun> _urunler = List<Urun>.from(UrunListesi.urunler);
  bool _hidePrices = false; // toggle for showing prices
  bool _darkMode = false; // toggle for theme mode

  void _addUrun(Urun yeni) {
    setState(() {
      _urunler.add(yeni);
    });
  }

  void _removeUrun(int index) {
    setState(() {
      _urunler.removeAt(index);
    });
  }

  void _showDetails(Urun u) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(u.ad),
        content: Text('Fiyat: ${u.fiyat} TL\nKategori: ${u.kategori}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // light/dark handled manually for reliability
    final bgColor = _darkMode ? Colors.grey[900] : Colors.white;
    final appBarColor = _darkMode ? Colors.grey[850] : Colors.blue;
    final textColor = _darkMode ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Text(
          'Ürün Listesi (${_urunler.length})',
          style: TextStyle(color: textColor),
        ),
        iconTheme: IconThemeData(color: textColor),
        titleTextStyle: TextStyle(
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
            ), // Padding'i normal bir değere çektik
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center, // Ortalamak istersen
              children: [
                const Text('Dark mode'),
                Switch(
                  value: _darkMode,
                  onChanged: (v) {
                    setState(() {
                      _darkMode = v;
                    });
                  },
                ),
                const SizedBox(width: 20), // İki ayar arasına biraz boşluk
                const Text('Fiyatları gizle'),
                Checkbox(
                  // CheckboxListTile yerine Checkbox kullandık
                  value: _hidePrices,
                  onChanged: (v) {
                    setState(() {
                      _hidePrices = v ?? false;
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _urunler.length,
              itemBuilder: (context, index) {
                final u = _urunler[index];
                final cardBg = _darkMode ? Colors.grey[800] : Colors.white;
                final itemTextColor = _darkMode ? Colors.white : Colors.black87;
                return Card(
                  color: cardBg,
                  margin: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 8,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _darkMode ? Colors.grey[700] : Colors.blue.shade100,
                      child: Text(u.ad.isNotEmpty ? u.ad[0] : '?', style: TextStyle(color: itemTextColor)),
                    ),
                    title: Text(u.ad, style: TextStyle(color: itemTextColor)),
                    subtitle: Text(
                      _hidePrices
                          ? u.kategori
                          : '${u.fiyat} TL - ${u.kategori}',
                      style: TextStyle(color: itemTextColor.withOpacity(0.85)),
                    ),
                    onTap: () => _showDetails(u),
                    onLongPress: () => _removeUrun(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push<Urun>(
            context,
            MaterialPageRoute(builder: (_) => const UrunEklePage()),
          );
          if (result != null) {
            _addUrun(result);
          }
        },
      ),
    );
  }
}
