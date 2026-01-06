import 'package:flutter/material.dart';
import 'keranjang.dart';
import 'profile_page.dart';
import 'pesanan.dart';
import 'product_list_page.dart';
import 'product_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ================= DATA ROKOK TERLARIS =================
  final List<Map<String, dynamic>> bestSellerProducts = const [
    {
      "name": "DJARUM SUPER",
      "price": 540000,
      "image": "assets/images/1.jpeg",
      "desc":"Djarum Super adalah rokok kretek filter premium yang diproduksi oleh PT Djarum di Indonesia. Produk ini dikenal luas karena perpaduan tembakau berkualitas tinggi dari Jawa dan Madura dengan cengkeh halus (Superfine Clove™) yang memberikan rasa khas dan aroma yang kuat serta aroma buah-aruman ringan pada asapnya."
    },
    {
      "name":"DJI SAM SOE",
      "price":311000,
      "image":"assets/images/4.jpg",
      "desc":"Dji Sam Soe adalah merek rokok kretek Indonesia yang diproduksi oleh PT HM Sampoerna Tbk. Merek ini merupakan produk pertama dan paling klasik dari Sampoerna, diperkenalkan sejak tahun 1913, dan dikenal luas di Indonesia sebagai salah satu rokok kretek premium tertua serta sering disebut sebagai “King of Kretek” karena reputasi kualitasnya yang tinggi."
    },
    {
      "name":"CLAS MILD",
      "price":350000,
      "image":"assets/images/11.jpeg",
      "desc":"Clas Mild adalah rokok kretek sigaret kretek mesin (SKM) dengan karakter mild / rendah tar dan nikotin yang diproduksi oleh PT Nojorono Tobacco International sejak tahun 2003 sebagai salah satu produk unggulan perusahaan di segmen low tar low nicotine (LTLN)."
    },
    {
      "name":"GUDANG GARAM SURYA",
      "price":400000,
      "image":"assets/images/23.jpg",
      "desc":"Surya 12 merujuk pada produk rokok dari Gudang Garam, khususnya varian yang berisi 12 batang per bungkus, seperti Gudang Garam Surya 12 Merah atau Surya 12 Coklat, yang terkenal dengan campuran tembakau dan cengkeh khas Indonesia dengan aroma dan rasa yang kuat, tersedia luas di pasaran daring maupun luring."
    },
    {
      "name": "SAMPOERNA MILD",
      "price": 410000,
      "image": "assets/images/24.jpg",
      "desc":"Sampoerna Mild adalah rokok sigaret kretek mesin (SKM) mild yang diproduksi oleh PT HM Sampoerna Tbk. Produk ini pertama kali diluncurkan pada tahun 1989 dan hingga kini menjadi salah satu rokok mild terlaris di Indonesia."
    },
    {
      "name":"DUNHILL MILD",
      "price":420000,
      "image":"assets/images/6.jpg",
      "desc":"Dunhill adalah merek mewah Inggris yang dikenal terutama untuk rokok premium (diproduksi oleh British American Tobacco), tetapi juga mencakup berbagai produk gaya hidup pria, termasuk parfum, pakaian desainer, dan aksesori berkualitas tinggi seperti produk kulit dan barang-barang tembakau. Merek ini melambangkan keahlian klasik Inggris, menawarkan produk dari rokok dengan kemasan khas hingga wewangian populer seperti Desire Blue dan perlengkapan pria lainnya."
    },
  ];

  // ================= DATA PEMBELIAN TERAKHIR =================
  final List<Map<String, dynamic>> lastPurchaseProducts = const [
    {
      "name": "SAMPOERNA MILD",
      "price": 410000,
      "image": "assets/images/24.jpg",
      "desc": "Sampoerna Mild adalah rokok sigaret kretek mesin (SKM) mild yang diproduksi oleh PT HM Sampoerna Tbk. Produk ini pertama kali diluncurkan pada tahun 1989 dan hingga kini menjadi salah satu rokok mild terlaris di Indonesia."
    },
    {
      "name": "GUDANG GARAM SURYA",
      "price": 400000,
      "image": "assets/images/23.jpg",
      "desc": "Surya 12 merujuk pada produk rokok dari Gudang Garam, khususnya varian yang berisi 12 batang per bungkus, seperti Gudang Garam Surya 12 Merah atau Surya 12 Coklat, yang terkenal dengan campuran tembakau dan cengkeh khas Indonesia dengan aroma dan rasa yang kuat, tersedia luas di pasaran daring maupun luring."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _bottomNav(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),

              const SizedBox(height: 15),
              _sectionTitle("PT ROKOK"),
              _companyGrid(),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProductListPage(),
                      ),
                    );
                  },
                  child: const Text("Lihat Semua Produk"),
                ),
              ),

              const SizedBox(height: 20),
              _sectionIconTitle(Icons.history, "Pembelian Terakhir"),
              _productSlider(context, lastPurchaseProducts),

              const SizedBox(height: 20),
              _sectionIconTitle(Icons.local_fire_department, "Rokok Terlaris"),
              _productSlider(context, bestSellerProducts),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      color: const Color(0xFF2ECC40),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Cari rokok",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.receipt_long, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PesananPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _sectionIconTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          Icon(icon, color: Colors.green.shade900),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              color: Colors.green.shade900,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ================= GRID PT =================
  Widget _companyGrid() {
    final names = [
      "PT Djarum",
      "PT HM Sampoerna",
      "PT Gudang Garam",
      "PT Wismilak",
      "PT Nojorono",
      "PT Bentoel",
    ];

    final images = [
      "assets/images/1.1.jpeg",
      "assets/images/2.2.jpeg",
      "assets/images/3.3.jpeg",
      "assets/images/4.4.jpeg",
      "assets/images/5.5.png",
      "assets/images/6.6.png",
    ];

    return Padding(
      padding: const EdgeInsets.all(12),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: .9,
        children: List.generate(names.length, (i) {
          return Column(
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: Image.asset(images[i], fit: BoxFit.contain),
              ),
              const SizedBox(height: 5),
              Text(
                names[i],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          );
        }),
      ),
    );
  }

  // ================= PRODUCT SLIDER =================
  Widget _productSlider(
      BuildContext context, List<Map<String, dynamic>> products) {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 15),
        itemCount: products.length,
        itemBuilder: (context, i) {
          final p = products[i];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: p),
                ),
              );
            },
            child: Container(
              width: 150,
              margin: const EdgeInsets.only(right: 15, top: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 5,
                    color: Colors.black12,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      p["image"],
                      height: 130,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    p["name"],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Rp ${p["price"].toString().replaceAllMapped(
                          RegExp(r'\\B(?=(\\d{3})+(?!\\d))'),
                          (m) => '.',
                        )}",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.green.shade900,
                      fontWeight: FontWeight.w600,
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

  // ================= BOTTOM NAV =================
  Widget _bottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: Colors.green.shade900,
      unselectedItemColor: Colors.green.shade400,
      onTap: (index) {
        if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const KeranjangPage()),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfilePage()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
      ],
    );
  }
}