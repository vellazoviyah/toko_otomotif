import 'package:flutter/material.dart';

void main() => runApp(OtomotifApp());

final List<Map<String, String>> allProducts = [
  {
    'title': 'Kunci Roda',
    'category': 'Alat Motor',
    'description': 'Kunci roda untuk melepas dan memasang ban motor',
    'image': 'images/alatmotor1.jpg',
    'details': 'Bahan baja kuat, anti karat, ukuran universal'
  },
  {
    'title': 'Obeng Set',
    'category': 'Alat Motor',
    'description': 'Set obeng lengkap untuk perawatan motor',
    'image': 'images/alatmotor2.jpg',
    'details': 'Obeng + dan -, berbagai ukuran, grip nyaman'
  },
  {
    'title': 'Dongkrak',
    'category': 'Alat Mobil',
    'description': 'Dongkrak hidrolik untuk angkat mobil',
    'image': 'images/alatmobil1.jpg',
    'details': 'Kapasitas 2 ton, sistem hidrolik, ringan & portable'
  },
  {
    'title': 'Toolkit Mobil',
    'category': 'Alat Mobil',
    'description': 'Peralatan perbaikan dasar untuk mobil',
    'image': 'images/alatmobil2.jpg',
    'details': 'Kunci pas, tang, obeng, semua dalam satu kotak'
  },
  {
    'title': 'Spion Motor',
    'category': 'Aksesoris Motor',
    'description': 'Spion motor universal',
    'image': 'images/aksesorismotor1.jpg',
    'details': 'Anti gores, sudut bisa diatur, desain sporty'
  },
  {
    'title': 'Helm Fullface',
    'category': 'Aksesoris Motor',
    'description': 'Helm pelindung fullface untuk keamanan',
    'image': 'images/aksesorismotor2.jpg',
    'details': 'SNI, busa nyaman, ventilasi udara'
  },
  {
    'title': 'Cover Jok Mobil',
    'category': 'Aksesoris Mobil',
    'description': 'Pelindung jok mobil bahan kulit sintetis',
    'image': 'images/aksesorismobil1.jpg',
    'details': 'Tahan air, mudah dipasang, cocok semua tipe mobil'
  },
  {
    'title': 'Lampu LED Mobil',
    'category': 'Aksesoris Mobil',
    'description': 'Lampu LED terang untuk mobil',
    'image': 'images/aksesorismobil2.jpg',
    'details': 'Hemat energi, cahaya putih terang, tahan lama'
  },
  {
    'title': 'Oli Mesin 10W-40',
    'category': 'Oli',
    'description': 'Oli mesin motor dengan viskositas 10W-40',
    'image': 'images/oli1.jpg',
    'details': 'Performa tinggi, melindungi mesin, tahan panas'
  },
  {
    'title': 'Oli Gardan',
    'category': 'Oli',
    'description': 'Oli khusus gardan motor atau mobil',
    'image': 'images/oli2.jpg',
    'details': 'Kekentalan optimal, perlindungan maksimal'
  },
  {
    'title': 'Ban Motor Tubeless',
    'category': 'Ban',
    'description': 'Ban motor tubeless anti bocor',
    'image': 'images/ban1.jpg',
    'details': 'Ukuran 90/90, cengkraman kuat, cocok semua cuaca'
  },
  {
    'title': 'Ban Mobil Ring 15',
    'category': 'Ban',
    'description': 'Ban mobil ukuran ring 15',
    'image': 'images/ban2.jpg',
    'details': 'Tahan lama, pattern grip bagus, suara senyap'
  },
  {
    'title': 'Filter Udara',
    'category': 'Alat Mobil',
    'description': 'Filter udara mobil untuk sirkulasi bersih',
    'image': 'images/alatmobil3.jpg',
    'details': 'Filter halus, mudah dipasang, cocok banyak tipe'
  },
  {
    'title': 'Tang Kombinasi',
    'category': 'Alat Motor',
    'description': 'Tang serbaguna untuk perbaikan motor',
    'image': 'images/alatmotor3.jpg',
    'details': 'Baja karbon, anti karat, pegangan ergonomis'
  },
  {
    'title': 'Stiker Body Motor',
    'category': 'Aksesoris Motor',
    'description': 'Stiker modifikasi tampilan motor',
    'image': 'images/aksesorismotor3.jpg',
    'details': 'Tahan air, desain keren, mudah dipasang'
  },
  {
    'title': 'Karpet Mobil',
    'category': 'Aksesoris Mobil',
    'description': 'Karpet interior mobil anti slip',
    'image': 'images/aksesorismobil3.jpg',
    'details': 'Karet berkualitas, mudah dibersihkan'
  },
  {
    'title': 'Oli Sintetik Racing',
    'category': 'Oli',
    'description': 'Oli untuk performa tinggi',
    'image': 'images/oli3.jpg',
    'details': 'Sintetik penuh, cocok untuk motor sport'
  },
  {
    'title': 'Ban Balap Motor',
    'category': 'Ban',
    'description': 'Ban racing untuk motor kecepatan tinggi',
    'image': 'images/ban3.jpg',
    'details': 'Cengkeraman tinggi, daya tahan di lintasan'
  },
  {
    'title': 'Pompa Ban',
    'category': 'Alat Motor',
    'description': 'Pompa angin manual untuk ban motor',
    'image': 'images/alatmotor4.jpg',
    'details': 'Portabel, mudah digunakan, tekanan kuat'
  },
  {
    'title': 'Cover Stir',
    'category': 'Aksesoris Mobil',
    'description': 'Pelindung stir mobil nyaman digenggam',
    'image': 'images/aksesorismobil4.jpg',
    'details': 'Anti slip, kulit sintetis, variasi warna'
  },
];

class OtomotifApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Otomotif',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/products': (context) => MyProductPage(),
        '/gallery': (context) => MyGalleryPage(),
        '/about': (context) => AboutAppPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.build, "label": "Alat Motor"},
    {"icon": Icons.handyman, "label": "Alat Mobil"},
    {"icon": Icons.emoji_objects, "label": "Aksesoris Motor"},
    {"icon": Icons.car_repair, "label": "Aksesoris Mobil"},
    {"icon": Icons.oil_barrel, "label": "Oli"},
    {"icon": Icons.tire_repair, "label": "Ban"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(
          child: Text(
            'OTOMOTIF STORE',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
        ],
      ),
      drawer: AppDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(20.0),
            color: Colors.lightBlueAccent.shade100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    'Ucapan Selamat Datang',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/products');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: Icon(Icons.shopping_cart),
                    label: Text('Jelajahi Produk Otomotif'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: categories.map((category) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MyProductPage(category: category['label']),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: Colors.white,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(category['icon'],
                              size: 50, color: Colors.lightBlueAccent),
                          SizedBox(height: 10),
                          Text(
                            category['label'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.lightBlue, // Ganti ungu menjadi teal di sini
            ),
            accountName: Text('Vella Zoviyah'),
            accountEmail: Text('12345vel@upiypdk.ac.id'),
            currentAccountPicture: CircleAvatar(
              backgroundImage:
                  AssetImage('images/profile.jpg'), // ambil dari lokal
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => Navigator.pushReplacementNamed(context, '/'),
          ),
          ListTile(
            leading: Icon(Icons.list),
            title: Text('My Product'),
            onTap: () => Navigator.pushNamed(context, '/products'),
          ),
          ListTile(
            leading: Icon(Icons.image),
            title: Text('Galeri'),
            onTap: () => Navigator.pushNamed(context, '/gallery'),
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('About App'),
            onTap: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
    );
  }
}

class MyProductPage extends StatelessWidget {
  final String? category;
  MyProductPage({this.category});

  @override
  Widget build(BuildContext context) {
    final filteredProducts = category == null
        ? allProducts
        : allProducts.where((p) => p['category'] == category).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
        title: Text(
          category == null ? 'My Product' : 'Produk ${category!}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      drawer: AppDrawer(),
      body: ListView.builder(
        itemCount: filteredProducts.length,
        itemBuilder: (context, index) {
          var product = filteredProducts[index];
          return ListTile(
            leading: Image.asset(
              product['image']!,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(product['title']!),
            subtitle: Text(product['description']!),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(product: product)),
            ),
          );
        },
      ),
    );
  }
}

class MyGalleryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
        title: Text(
          'My Gallery',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      drawer: AppDrawer(),
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: allProducts.length,
        itemBuilder: (context, index) {
          var item = allProducts[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(product: item)),
            ),
            child: GridTile(
              child: Image.asset(
                item['image']!,
                fit: BoxFit.cover,
              ),
              footer: GridTileBar(
                backgroundColor: Colors.black54,
                title: Text(item['title']!, style: TextStyle(fontSize: 12)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Map<String, String> product;
  DetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
        title: Text(
          product['title']!,
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  product['image']!,
                  height: 200,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 16),
              Text(product['title']!,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text(product['description']!, style: TextStyle(fontSize: 16)),
              SizedBox(height: 20),
              Text('Detail:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text(product['details'] ?? 'Tidak ada detail tambahan.',
                  style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutAppPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
        title: Text(
          'About App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      drawer: AppDrawer(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Aplikasi ini dibuat untuk menampilkan daftar dan galeri produk otomotif. Dibuat dengan Flutter oleh VELLA ZOVIYAH.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
