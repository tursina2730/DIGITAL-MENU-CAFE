import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const DigitalMenuCafeApp());
}

class DigitalMenuCafeApp extends StatelessWidget {
  const DigitalMenuCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Menu Café',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xff6F4E37),
        scaffoldBackgroundColor: const Color(0xffFFF8F0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff6F4E37),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff6F4E37),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Digital Menu Café"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // ===========================
            // HEADER
            // ===========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: const BoxDecoration(
                  color: Color(0xff6F4E37),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [

                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.local_cafe,
                      size: 45,
                      color: Colors.brown,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Digital Menu Café",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Selamat Datang",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Pesan makanan dan minuman favoritmu dengan mudah.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 20),

            // ===========================
            // MENU DASHBOARD
            // ===========================

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.25,
                children: [

                  dashboardCard(
                    context,
                    Icons.restaurant_menu,
                    "Daftar Menu",
                    Colors.orange,
                    const MenuPage(),
                  ),

                  dashboardCard(
                    context,
                    Icons.shopping_cart,
                    "Pesanan Saya",
                    Colors.green,
                    const PesananPage(),
                  ),

                  dashboardCard(
                    context,
                    Icons.person,
                    "Profil",
                    Colors.blue,
                    const ProfilPage(),
                  ),

                  dashboardCard(
                    context,
                    Icons.info,
                    "Tentang",
                    Colors.purple,
                    const AboutPage(),
                  ),

                  dashboardCard(
                    context,
                    Icons.location_on,
                    "Lokasi",
                    Colors.red,
                    const LokasiPage(),
                  ),

                  dashboardCard(
                    context,
                    Icons.phone,
                    "Kontak",
                    Colors.teal,
                    const KontakPage(),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            Card(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [

                    Row(
                      children: [

                        Icon(
                          Icons.coffee,
                          color: Colors.brown,
                          size: 35,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Promo Hari Ini",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Diskon 20% untuk semua jenis kopi setiap hari Senin. "
                      "Nikmati Cappuccino, Latte, Americano, Matcha Latte, dan minuman favorit lainnya dengan harga spesial.",
                      textAlign: TextAlign.justify,
                    ),

                  ],
                ),
              ),
            ),

            SizedBox(height: 25),

            Text(
              "© 2026 Digital Menu Café",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 20),

          ],
        ),
      ),
    );
  }

  Widget dashboardCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Widget page,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },
      child: Card(
        elevation: 5,
        color: color.withOpacity(0.10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              CircleAvatar(
                radius: 20,
                backgroundColor: color.withOpacity(0.14),
                child: Icon(
                  icon,
                  size: 24,
                  color: color,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  final List<Map<String, String>> menuList = const [
    {
      "nama": "☕ Cappuccino",
      "harga": "Rp 22.000",
      "gambar": "assets/images/cappuccino.png",
      "deskripsi":
          "Perpaduan espresso, susu segar, dan foam yang lembut dengan cita rasa khas kopi Italia."
    },
    {
      "nama": "☕ Kopi Latte",
      "harga": "Rp 20.000",
      "gambar": "assets/images/latte.png",
      "deskripsi":
          "Espresso dipadukan dengan susu segar yang menghasilkan rasa lembut."
    },
    {
      "nama": "☕ Americano",
      "harga": "Rp 18.000",
      "gambar": "assets/images/americano.png",
      "deskripsi":
          "Espresso dengan tambahan air panas yang menghasilkan rasa kopi yang kuat."
    },
    {
      "nama": "🍵 Matcha Latte",
      "harga": "Rp 25.000",
      "gambar": "assets/images/matcha.png",
      "deskripsi":
          "Minuman teh hijau premium dengan campuran susu segar."
    },
    {
      "nama": "🥤 Chocolate Frappe",
      "harga": "Rp 28.000",
      "gambar": "assets/images/frappe.png",
      "deskripsi":
          "Minuman cokelat dingin dengan whipped cream yang menyegarkan."
    },
    {
      "nama": "🧋 Smoothie",
      "harga": "Rp 30.000",
      "gambar": "assets/images/smoothie.png",
      "deskripsi":
          "Smoothie buah stroberi segar dengan rasa manis dan menyegarkan."
    },
  ];

  Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
  }

  Color _itemColor(String name) {
    if (name.contains('Cappuccino') || name.contains('Kopi Latte') || name.contains('Americano')) {
      return const Color(0xFF6F4E37);
    } else if (name.contains('Matcha')) {
      return const Color(0xFF3E7D4F);
    } else if (name.contains('Chocolate')) {
      return const Color(0xFF8B4513);
    } else if (name.contains('Smoothie')) {
      return const Color(0xFFB03060);
    }
    return Colors.brown;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Menu"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: menuList.length,
        itemBuilder: (context, index) {
          final menu = menuList[index];

          final color = _itemColor(menu["nama"]!);
          return Card(
            elevation: 6,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(
                  colors: [Colors.white, color.withOpacity(0.18)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: color.withOpacity(0.75), width: 1.0),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.12),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.local_cafe,
                        color: _darken(color, 0.2),
                        size: 30,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                menu["nama"]!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Chip(
                              backgroundColor: color.withOpacity(0.25),
                              label: Text(
                                menu["harga"]!,
                                style: TextStyle(
                                  color: _darken(color, 0.4),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Text(
                          menu["deskripsi"]!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.remove_red_eye),
                            label: const Text("Lihat Detail"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: color,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailMenuPage(
                                    nama: menu["nama"]!,
                                    harga: menu["harga"]!,
                                    gambar: menu["gambar"]!,
                                    deskripsi: menu["deskripsi"]!,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailMenuPage extends StatefulWidget {
  final String nama;
  final String harga;
  final String gambar;
  final String deskripsi;

  const DetailMenuPage({
    super.key,
    required this.nama,
    required this.harga,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  State<DetailMenuPage> createState() => _DetailMenuPageState();
}

class _DetailMenuPageState extends State<DetailMenuPage> {
  final namaController = TextEditingController();
  final mejaController = TextEditingController();
  final jumlahController = TextEditingController();
  final catatanController = TextEditingController();

  IconData _menuIcon(String name) {
    final n = name.toLowerCase();
    if (n.contains('cappuccino') || n.contains('kopi') || n.contains('latte') || n.contains('americano')) {
      return Icons.local_cafe;
    } else if (n.contains('matcha')) {
      return Icons.spa;
    } else if (n.contains('frappe') || n.contains('chocolate') || n.contains('cokelat')) {
      return Icons.icecream;
    } else if (n.contains('smoothie') || n.contains('juice')) {
      return Icons.local_drink;
    }
    return Icons.restaurant_menu;
  }

  Color _detailItemColor(String name) {
    if (name.toLowerCase().contains('cappuccino') || name.toLowerCase().contains('kopi') || name.toLowerCase().contains('americano')) {
      return const Color(0xFF6F4E37);
    } else if (name.toLowerCase().contains('matcha')) {
      return const Color(0xFF3E7D4F);
    } else if (name.toLowerCase().contains('chocolate') || name.toLowerCase().contains('frappe')) {
      return const Color(0xFF8B4513);
    } else if (name.toLowerCase().contains('smoothie')) {
      return const Color(0xFFB03060);
    }
    return Colors.brown;
  }

  String _cleanName(String name) {
    return name.replaceAll(RegExp(r'^[^A-Za-z0-9]+'), '').trim();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nama),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Tampilkan ikon besar untuk semua menu (tidak perlu file gambar)
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: _detailItemColor(widget.nama).withOpacity(0.06),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundColor: _detailItemColor(widget.nama).withOpacity(0.16),
                      child: Icon(
                        _menuIcon(widget.nama),
                        size: 48,
                        color: _detailItemColor(widget.nama),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _cleanName(widget.nama),
                      style: TextStyle(
                        fontSize: 16,
                        color: _detailItemColor(widget.nama).withOpacity(0.95),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.nama,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              widget.harga,
              style: const TextStyle(
                color: Colors.brown,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              widget.deskripsi,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            const Divider(),

            const Text(
              "Form Pemesanan",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Pemesan",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: mejaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nomor Meja",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.table_restaurant),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Jumlah Pesanan",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.shopping_cart),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: catatanController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Catatan",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.note),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_bag),

                label: const Text(
                  "Pesan Sekarang",
                  style: TextStyle(fontSize: 18),
                ),

                onPressed: () {

                  if (namaController.text.isEmpty ||
                      mejaController.text.isEmpty ||
                      jumlahController.text.isEmpty) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Lengkapi data terlebih dahulu"),
                      ),
                    );

                    return;
                  }

                  pesananList.add({

                    "menu": widget.nama,

                    "harga": widget.harga,

                    "nama": namaController.text,

                    "meja": mejaController.text,

                    "jumlah": jumlahController.text,

                    "catatan": catatanController.text,

                    "jam": TimeOfDay.now().format(context),

                  });

                  ScaffoldMessenger.of(context).showSnackBar(

                    const SnackBar(

                      content: Text("Pesanan berhasil ditambahkan"),

                    ),

                  );

                  Navigator.pop(context);

                },

              ),

            ),

          ],

        ),

      ),

    );

  }

}

/// ===============================
/// DATA PESANAN GLOBAL
/// ===============================
List<Map<String, String>> pesananList = [];

class PesananPage extends StatefulWidget {
  const PesananPage({super.key});

  @override
  State<PesananPage> createState() => _PesananPageState();
}

class _PesananPageState extends State<PesananPage> {

  int hitungTotal(String harga, String jumlah) {

    String angka =
        harga.replaceAll("Rp", "")
             .replaceAll(".", "")
             .replaceAll(" ", "");

    int h = int.tryParse(angka) ?? 0;
    int j = int.tryParse(jumlah) ?? 1;

    return h * j;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Pesanan Saya"),
        centerTitle: true,
      ),

      body: pesananList.isEmpty

          ? const Center(

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 90,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Belum Ada Pesanan",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            )

          : ListView.builder(

              padding: const EdgeInsets.all(12),

              itemCount: pesananList.length,

              itemBuilder: (context, index) {

                final data = pesananList[index];

                int total = hitungTotal(
                  data["harga"]!,
                  data["jumlah"]!,
                );

                return Card(

                  elevation: 5,

                  margin: const EdgeInsets.only(bottom: 15),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Padding(

                    padding: const EdgeInsets.all(15),

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Row(

                          children: [

                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.brown.shade100,
                              child: const Icon(
                                Icons.local_cafe,
                                color: Colors.brown,
                                size: 32,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    data["menu"]!,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    data["harga"]!,
                                    style: const TextStyle(
                                      color: Colors.brown,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                ],
                              ),
                            ),

                          ],
                        ),

                        const Divider(height: 30),

                        Text("👤 Nama : ${data["nama"]}"),
                        const SizedBox(height: 5),

                        Text("🪑 Meja : ${data["meja"]}"),
                        const SizedBox(height: 5),

                        Text("🛒 Jumlah : ${data["jumlah"]}"),
                        const SizedBox(height: 5),

                        Text("🕒 Jam : ${data["jam"]}"),
                        const SizedBox(height: 5),

                        Text("📝 Catatan : ${data["catatan"]}"),
                        const SizedBox(height: 10),

                        Container(

                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(

                            color: Colors.orange.shade50,

                            borderRadius:
                                BorderRadius.circular(10),

                          ),

                          child: Row(

                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,

                            children: [

                              const Text(
                                "Total Harga",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Text(
                                "Rp $total",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),

                            ],
                          ),
                        ),

                        const SizedBox(height: 15),

                        SizedBox(

                          width: double.infinity,

                          child: ElevatedButton.icon(

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),

                            icon: const Icon(Icons.delete),

                            label: const Text("Hapus Pesanan"),

                            onPressed: () {

                              setState(() {

                                pesananList.removeAt(index);

                              });

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(

                                const SnackBar(

                                  content:
                                      Text("Pesanan berhasil dihapus"),

                                ),

                              );

                            },

                          ),

                        ),

                      ],

                    ),

                  ),

                );

              },

            ),

    );

  }

}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F5F2),

      appBar: AppBar(
        title: const Text("Profil"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 30),

            // FOTO PROFIL (opsi A: CircleAvatar dengan Icons.account_circle)
            CircleAvatar(
              radius: 70,
              backgroundColor: Colors.brown.shade200,
              child: const Icon(
                Icons.account_circle,
                size: 70,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Tursina",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Teknik Informatika",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            _buildCard(
              Icons.school,
              "Universitas",
              "Universitas Jabal Ghafur",
            ),

            _buildCard(
              Icons.email,
              "Email",
              "tursina@gmail.com",
            ),

            _buildCard(
              Icons.phone_android,
              "Nomor HP",
              "08xxxxxxxxxx",
            ),

            _buildCard(
              Icons.code,
              "Framework",
              "Flutter",
            ),

            _buildCard(
              Icons.language,
              "Bahasa",
              "Dart",
            ),

            _buildCard(
              Icons.verified,
              "Versi",
              "1.0",
            ),

            const SizedBox(height: 25),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 18),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.brown.shade50,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [

                  Icon(
                    Icons.coffee,
                    color: Colors.brown,
                    size: 45,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Digital Menu Café",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Aplikasi Digital Menu Café dibuat menggunakan Flutter "
                    "untuk mempermudah pelanggan melihat daftar menu, "
                    "melakukan pemesanan makanan dan minuman, serta "
                    "mengelola pesanan dengan mudah.",
                    textAlign: TextAlign.justify,
                  ),

                ],
              ),
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }

  Widget _buildCard(
      IconData icon,
      String title,
      String value,
      ) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 7,
      ),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.brown.shade100,
          child: Icon(
            icon,
            color: Colors.brown,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F5F2),

      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // Logo Aplikasi
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.brown.shade100,
              child: const Icon(
                Icons.local_cafe,
                size: 70,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "☕ Digital Menu Café",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Versi 1.0",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Digital Menu Café merupakan aplikasi yang dibuat menggunakan "
                  "Framework Flutter untuk mempermudah pelanggan melihat daftar menu, "
                  "melakukan pemesanan makanan maupun minuman, serta menyimpan data "
                  "pesanan secara praktis. Aplikasi ini dirancang dengan tampilan "
                  "modern, sederhana, dan mudah digunakan sehingga memberikan "
                  "pengalaman pengguna yang nyaman.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "Fitur Aplikasi",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    SizedBox(height: 12),

                    ListTile(
                      leading: Icon(Icons.restaurant_menu,color: Colors.brown),
                      title: Text("Daftar Menu Café"),
                    ),

                    ListTile(
                      leading: Icon(Icons.shopping_cart,color: Colors.green),
                      title: Text("Pemesanan Menu"),
                    ),

                    ListTile(
                      leading: Icon(Icons.receipt_long,color: Colors.orange),
                      title: Text("Pesanan Saya"),
                    ),

                    ListTile(
                      leading: Icon(Icons.person,color: Colors.blue),
                      title: Text("Profil Pengguna"),
                    ),

                    ListTile(
                      leading: Icon(Icons.info,color: Colors.purple),
                      title: Text("Informasi Aplikasi"),
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: const [

                    Row(
                      children: [

                        Icon(Icons.code,color: Colors.deepOrange),

                        SizedBox(width: 10),

                        Text(
                          "Framework : Flutter",
                          style: TextStyle(fontSize: 16),
                        ),

                      ],
                    ),

                    SizedBox(height: 12),

                    Row(
                      children: [

                        Icon(Icons.language,color: Colors.blue),

                        SizedBox(width: 10),

                        Text(
                          "Bahasa : Dart",
                          style: TextStyle(fontSize: 16),
                        ),

                      ],
                    ),

                    SizedBox(height: 12),

                    Row(
                      children: [

                        Icon(Icons.phone_android,color: Colors.green),

                        SizedBox(width: 10),

                        Text(
                          "Platform : Android",
                          style: TextStyle(fontSize: 16),
                        ),

                      ],
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.brown.shade50,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 40,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Terima kasih telah menggunakan aplikasi Digital Menu Café.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "© 2026 Digital Menu Café",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}

class LokasiPage extends StatelessWidget {
  const LokasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F5F2),

      appBar: AppBar(
        title: const Text("Lokasi Café"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // Gambar Lokasi (fallback ke ikon jika file tidak ada)
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "assets/images/lokasi.jpg",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    height: 220,
                    width: double.infinity,
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 140,
                            height: 140,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFFEBEB),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 100,
                            height: 100,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFFE6E6),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Icon(
                            Icons.location_on,
                            size: 56,
                            color: Colors.red.shade700,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "📍 Digital Menu Café",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [

                    ListTile(
                      leading: Icon(
                        Icons.location_on,
                        color: Colors.red,
                      ),
                      title: Text(
                        "Alamat",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "Jl. Medan - Banda Aceh\nKabupaten Pidie\nAceh",
                      ),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(
                        Icons.access_time,
                        color: Colors.blue,
                      ),
                      title: Text(
                        "Jam Operasional",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "08.00 WIB - 22.00 WIB",
                      ),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(
                        Icons.calendar_month,
                        color: Colors.green,
                      ),
                      title: Text(
                        "Hari Buka",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "Senin - Minggu",
                      ),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(
                        Icons.phone,
                        color: Colors.orange,
                      ),
                      title: Text(
                        "Telepon",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "0812-3456-7890",
                      ),
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                ),

                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Fitur Google Maps akan ditambahkan.",
                      ),
                    ),
                  );
                },

                icon: const Icon(Icons.map),

                label: const Text(
                  "Lihat Lokasi",
                  style: TextStyle(fontSize: 18),
                ),

              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.brown.shade50,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.coffee,
                    color: Colors.brown,
                    size: 40,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Digital Menu Café siap melayani pelanggan setiap hari dengan berbagai pilihan makanan dan minuman berkualitas.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

          ],
        ),
      ),
    );
  }
}

class KontakPage extends StatelessWidget {
  const KontakPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F5F2),

      appBar: AppBar(
        title: const Text("Hubungi Kami"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // Logo
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.brown.shade100,
              child: const Icon(
                Icons.local_cafe,
                size: 70,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Digital Menu Café",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Hubungi kami melalui kontak berikut",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: const [

                  ListTile(
                    leading: Icon(
                      Icons.phone,
                      color: Colors.green,
                    ),
                    title: Text("Telepon"),
                    subtitle: Text("0812-3456-7890"),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.email,
                      color: Colors.red,
                    ),
                    title: Text("Email"),
                    subtitle: Text("digitalmenucafe@gmail.com"),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.language,
                      color: Colors.blue,
                    ),
                    title: Text("Website"),
                    subtitle: Text("www.digitalmenucafe.com"),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.chat,
                      color: Colors.green,
                    ),
                    title: Text("WhatsApp"),
                    subtitle: Text("0812-3456-7890"),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.camera_alt,
                      color: Colors.purple,
                    ),
                    title: Text("Instagram"),
                    subtitle: Text("@digitalmenucafe"),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(
                      Icons.facebook,
                      color: Colors.blue,
                    ),
                    title: Text("Facebook"),
                    subtitle: Text("Digital Menu Café"),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                ),

                icon: const Icon(Icons.call),

                label: const Text(
                  "Hubungi Kami",
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),

                onPressed: () {

                  ScaffoldMessenger.of(context).showSnackBar(

                    const SnackBar(

                      content: Text(
                        "Terima kasih telah menghubungi Digital Menu Café.",
                      ),

                    ),

                  );

                },

              ),

            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.brown.shade50,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.support_agent,
                    size: 45,
                    color: Colors.brown,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Customer Service siap melayani pertanyaan, kritik, dan saran Anda setiap hari pukul 08.00 - 22.00 WIB.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "© 2026 Digital Menu Café",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

          ],
        ),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const DashboardPage(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.brown.shade100,

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            CircleAvatar(
              radius: 70,
              backgroundColor: Colors.white,
              child: Image.asset(
                "assets/images/logo.png",
                width: 80,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Digital Menu Café",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Selamat Datang",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 40),

            const CircularProgressIndicator(
              color: Colors.brown,
            ),

            const SizedBox(height: 40),

            const Text(
              "Versi 1.0",
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Developed by Tursina",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }
}