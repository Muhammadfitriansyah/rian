import 'package:flutter/material.dart';

void main() {
  runApp(MotoPartsApp());
}

class MotoPartsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MotoParts Store"),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Cari sparepart motor...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            // Banner promo
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(20),
              color: Colors.grey[300],
              child: Center(
                child: Text(
                  "Diskon 20% Oli Motor",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // Kategori
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Kategori",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Icon(Icons.local_gas_station), Text("Oli")]),
                Column(children: [Icon(Icons.circle), Text("Ban")]),
                Column(children: [Icon(Icons.lightbulb), Text("Lampu")]),
                Column(children: [Icon(Icons.stop_circle), Text("Kampas")]),
              ],
            ),

            // Rekomendasi produk
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Rekomendasi Produk",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: Icon(Icons.local_gas_station),
              title: Text("Oli Yamalube"),
              subtitle: Text("Rp 45.000"),
              trailing: ElevatedButton(onPressed: () {}, child: Text("Tambah")),
            ),
            ListTile(
              leading: Icon(Icons.circle),
              title: Text("Ban IRC NR25"),
              subtitle: Text("Rp 220.000"),
              trailing: ElevatedButton(onPressed: () {}, child: Text("Tambah")),
            ),
            ListTile(
              leading: Icon(Icons.lightbulb),
              title: Text("Lampu LED Osram"),
              subtitle: Text("Rp 75.000"),
              trailing: ElevatedButton(onPressed: () {}, child: Text("Tambah")),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: "Kategori"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Keranjang"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Akun"),
        ],
      ),
    );
  }
}
