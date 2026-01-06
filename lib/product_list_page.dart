import 'package:flutter/material.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        "name": "DJARUM SUPER",
        "price": 540000,
        "image": "assets/images/1.jpeg",
        "desc": "Djarum Super adalah rokok kretek filter premium yang diproduksi oleh PT Djarum di Indonesia. Produk ini dikenal luas karena perpaduan tembakau berkualitas tinggi dari Jawa dan Madura dengan cengkeh halus (Superfine Clove™) yang memberikan rasa khas dan aroma yang kuat serta aroma buah-aruman ringan pada asapnya."
      },
      {
        "name": "SAMPOERNA HIJAU 12",
        "price": 341000,
        "image": "assets/images/2.jpeg",
        "desc": "Sampoerna Hijau 12 adalah rokok kretek Indonesia yang diproduksi oleh PT HM Sampoerna Tbk. Produk ini merupakan rokok kretek dengan flavor khas tembakau dan cengkeh, yang dikenal cukup kuat dan beraroma tradisional Indonesia."
      },
      {
        "name": "GUDANG GARAM MERAH",
        "price": 270000,
        "image": "assets/images/3.jpg",
        "desc": "Gudang Garam Merah adalah rokok kretek tradisional Indonesia yang diproduksi oleh PT Gudang Garam Tbk, salah satu perusahaan rokok terbesar di Indonesia yang terkenal dengan produk kretek berkualitas tinggi."
      },
      {
        "name": "DJI SAM SOE",
        "price": 311000,
        "image": "assets/images/4.jpg",
        "desc": "Dji Sam Soe adalah merek rokok kretek Indonesia yang diproduksi oleh PT HM Sampoerna Tbk. Merek ini merupakan produk pertama dan paling klasik dari Sampoerna, diperkenalkan sejak tahun 1913, dan dikenal luas di Indonesia sebagai salah satu rokok kretek premium tertua serta sering disebut sebagai “King of Kretek” karena reputasi kualitasnya yang tinggi."
      },
      {
        "name": "DJARUM BLACK",
        "price": 335000,
        "image": "assets/images/5.jpg",
        "desc": "Djarum Black adalah rokok kretek Indonesia yang diproduksi oleh PT Djarum, terkenal dengan blended tembakau dan cengkeh berkualitas tinggi yang menghasilkan rasa dan aroma khas kretek. Produk ini termasuk premium clove cigarette yang dikenal karena karakter rasanya yang kuat, spicy-aromatic, dan pengalaman merokok yang khas."
      },
      {
        "name": "DUNHIL MILD",
        "price": 420000,
        "image": "assets/images/6.jpg",
        "desc": "Dunhill adalah merek mewah Inggris yang dikenal terutama untuk rokok premium (diproduksi oleh British American Tobacco), tetapi juga mencakup berbagai produk gaya hidup pria, termasuk parfum, pakaian desainer, dan aksesori berkualitas tinggi seperti produk kulit dan barang-barang tembakau. Merek ini melambangkan keahlian klasik Inggris, menawarkan produk dari rokok dengan kemasan khas hingga wewangian populer seperti Desire Blue dan perlengkapan pria lainnya."
      },
      {
        "name": "MINAK DJINGGO",
        "price": 460000,
        "image": "assets/images/7.jpg",
        "desc": "Minak Djinggo adalah rokok kretek tradisional Indonesia yang diproduksi oleh PT Nojorono Tobacco International di Kudus, Jawa Tengah. Produk ini dikenal sebagai pelopor sigaret kretek tangan (SKT) perusahaan dan menjadi salah satu produk ikonik sejak diluncurkan pertama kali pada tahun 1932."
      },
      {
        "name": "AROMA SLIM",
        "price": 305000,
        "image": "assets/images/8.jpeg",
        "desc": "Aroma Slim adalah rokok kretek tradisional Indonesia yang termasuk Sigaret Kretek Tangan (SKT) berukuran ramping (slim), diproduksi oleh PT Aroma Tobacco International, bagian dari grup Nojorono yang fokus pada kretek tangan. Produk ini diluncurkan sekitar tahun 2011 sebagai inovasi kretek non-filter dengan batang lebih kecil dari ukuran SKT biasa."
      },
      {
        "name": "JANAKA",
        "price": 330000,
        "image": "assets/images/9.jpeg",
        "desc": "Janaka adalah merk rokok kretek Indonesia yang termasuk dalam kategori Sigaret Kretek Tangan (SKT) — yaitu rokok kretek yang dibuat manual dari campuran tembakau dan cengkeh berkualitas, diproduksi oleh pabrikan rokok di bawah Nojorono (termasuk PT Nikorama Citra Tobacco). Produk ini dikenal sebagai rokok kretek yang memiliki cita rasa khas Indonesia dan terjangkau di pasaran."
      },
      {
        "name": "SAROJA",
        "price": 295000,
        "image": "assets/images/10.jpeg",
        "desc": "Saroja adalah rokok kretek tradisional Indonesia dari kategori Sigaret Kretek Tangan (SKT) yang diproduksi oleh PT Nojorono Tobacco International (NTI), perusahaan rokok besar asal Kudus, Jawa Tengah yang sudah berpengalaman sejak 1932."
      },
      {
        "name": "CLAS MILD",
        "price": 350000,
        "image": "assets/images/11.jpeg",
        "desc": "Clas Mild adalah rokok kretek sigaret kretek mesin (SKM) dengan karakter mild / rendah tar dan nikotin yang diproduksi oleh PT Nojorono Tobacco International sejak tahun 2003 sebagai salah satu produk unggulan perusahaan di segmen low tar low nicotine (LTLN)."
      },
      {
        "name": "JAZI KRETEK",
        "price": 345000,
        "image": "assets/images/12.jpeg",
        "desc": "Jazy Kretek adalah rokok kretek Indonesia yang diproduksi oleh Nojorono Group / PT Nojorono Tobacco International dan termasuk dalam kategori sigaret kretek tangan (SKT) yang artinya rokoknya dibuat manual dari campuran tembakau dan cengkeh khas kretek Indonesia."
      },
      {
        "name": "CLAS MILD SILVER",
        "price": 355000,
        "image": "assets/images/13.jpeg",
        "desc": "Clas Mild Silver adalah varian rokok kretek mesin (SKM) dengan karakter mild (ringan) yang diproduksi oleh PT Nojorono Tobacco International di Indonesia. Varian ini merupakan spin-off dari Clas Mild reguler, diluncurkan tahun 2019 untuk memenuhi kebutuhan perokok yang ingin sensasi lebih ringan dan harga lebih terjangkau."
      },
      {
        "name": "CLAS MILD REDMAX",
        "price": 380000,
        "image": "assets/images/14.jpeg",
        "desc": "Clas Mild Redmax adalah varian rokok kretek mesin (SKM) mild (Low Tar Low Nicotine) yang diproduksi oleh PT Nojorono Tobacco International sebagai edisi pengembangan dari seri Clas Mild. Produk ini pertama kali diluncurkan sekitar tahun 2021 sebagai inovasi terbaru di lini Clas Mild."
      },
      {
        "name": "LUCKY STRIKE",
        "price": 395000,
        "image": "assets/images/15.jpeg",
        "desc": "Lucky Strike adalah merek rokok internasional klasik yang awalnya berasal dari Amerika Serikat dan kini diproduksi serta dipasarkan di berbagai negara — termasuk Indonesia melalui PT Bentoel Internasional Investama Tbk di bawah lisensi BAT."
      },
      {
        "name": "DUNHIL BLACK",
        "price": 360000,
        "image": "assets/images/16.jpeg",
        "desc": "Dunhill Black adalah rokok mesin berfilter dengan karakter rasa yang lebih kuat dan penuh dibanding varian Dunhill mild lain, termasuk profil tembakau yang kaya dan cita rasa yang lebih “tebal”. Produk ini sering dikenal sebagai versi premium klasik dari Dunhill yang menghadirkan sensasi rasa tembakau full-flavor yang lebih intens daripada varian yang lebih ringan."
      },
      {
        "name": "PALL MALL",
        "price": 365000,
        "image": "assets/images/17.jpeg",
        "desc": "Pall Mall adalah merek rokok internasional klasik yang pertama kali diperkenalkan pada tahun 1899 dan kemudian dibeli oleh British American Tobacco (BAT), menjadi salah satu merek global yang beredar di banyak negara."
      },
      {
        "name": "NEO MILD",
        "price": 375000,
        "image": "assets/images/18.jpeg",
        "desc": "Neo Mild adalah merk rokok kretek mesin (SKM) dengan karakter mild / rendah tar & nikotin yang termasuk dalam portofolio merek lokal dari PT Bentoel Internasional Investama Tbk, perusahaan rokok Indonesia yang merupakan bagian dari British American Tobacco (BAT) Group."
      },
      {
        "name": "COUNTRY",
        "price": 385000,
        "image": "assets/images/19.jpeg",
        "desc": "Country (sering dikenal sebagai Country International atau Country Merah) adalah merk rokok putih mesin (SPM – Sigaret Putih Mesin) yang dulunya diproduksi oleh PT Bentoel Internasional Investama Tbk dan kini juga didukung oleh anak perusahaan seperti PT Adhitama Sejahtera Abadi dalam edisi yang diluncurkan kembali."
      },
      {
        "name": "ARDATH",
        "price": 305000,
        "image": "assets/images/20.jpeg",
        "desc": "Ardath adalah merek rokok putih mesin (Sigaret Putih Mesin / SPM) yang dulu cukup dikenal di Indonesia, terutama pada era 1980–1990-an, dan pernah diproduksi serta dipasarkan oleh Bentoel Group (sekarang di bawah British American Tobacco) sebagai bagian dari lini produk rokok putih."
      },
      {
        "name": "BENTOEL",
        "price": 315000,
        "image": "assets/images/21.jpeg",
        "desc": "Bentoel memiliki rangkaian merek rokok yang cukup luas, meliputi kretek mesin, kretek tangan, dan rokok putih, berikut karakter utamanya:"
      },
      {
        "name": "TALI JAGAT",
        "price": 400000,
        "image": "assets/images/22.jpeg",
        "desc": "Tali Jagat adalah merk rokok kretek Indonesia yang termasuk kategori sigaret kretek tangan (SKT) — rokok yang linting/dibuat tangan dari campuran tembakau dan cengkeh khas kretek Indonesia."
      },
      {
        "name": "GUDANG GARAM SURYA",
        "price": 400000,
        "image": "assets/images/23.jpg",
        "desc": "Surya 12 merujuk pada produk rokok dari Gudang Garam, khususnya varian yang berisi 12 batang per bungkus, seperti Gudang Garam Surya 12 Merah atau Surya 12 Coklat, yang terkenal dengan campuran tembakau dan cengkeh khas Indonesia dengan aroma dan rasa yang kuat, tersedia luas di pasaran daring maupun luring."
      },
      {
         "name": "SAMPOERNA MILD",
        "price": 410000,
        "image": "assets/images/24.jpg",
        "desc": "Sampoerna Mild adalah rokok sigaret kretek mesin (SKM) mild yang diproduksi oleh PT HM Sampoerna Tbk. Produk ini pertama kali diluncurkan pada tahun 1989 dan hingga kini menjadi salah satu rokok mild terlaris di Indonesia.",
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Semua Produk"),
        backgroundColor: const Color(0xFF2ECC40),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: products.length,
        itemBuilder: (context, i) {
          final p = products[i];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Image.asset(
                p["image"] as String,
                width: 50,
                fit: BoxFit.contain,
              ),
              title: Text(
                p["name"] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "Rp ${_formatPrice(p["price"] as int)}",
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(product: p),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // ================= FORMAT HARGA =================
  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }
}