import 'package:flutter/material.dart';

class SyaratKetentuanPage extends StatelessWidget {
  const SyaratKetentuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2ECC40),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Sarat & Ketentuan"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _Title("Syarat & Ketentuan - FAMADHA"),

            _Paragraph(
              "Selamat datang di FAMADHA!\n\n"
              "Syarat dan Ketentuan ini mengatur penggunaan situs web dan layanan kami. "
              "Dengan mengakses atau menggunakan layanan kami, Anda setuju untuk mematuhi "
              "seluruh syarat yang berlaku. Harap baca dengan seksama."
            ),

            _Section(
              "1. Penerimaan Syarat",
              "Dengan menggunakan situs web FAMADHA, Anda setuju untuk terikat oleh "
              "Syarat dan Ketentuan ini serta Kebijakan Privasi kami. Jika Anda tidak setuju, "
              "mohon untuk tidak menggunakan layanan kami.",
            ),

            _Section(
              "2. Perubahan Syarat",
              "FAMADHA berhak mengubah Syarat dan Ketentuan ini kapan saja. "
              "Perubahan akan berlaku segera setelah dipublikasikan. "
              "Dengan terus menggunakan layanan, Anda menyetujui versi terbaru.",
            ),

            _Section(
              "3. Pendaftaran Akun",
              "Beberapa layanan memerlukan pendaftaran akun. Anda bertanggung jawab "
              "menjaga kerahasiaan akun dan kata sandi serta seluruh aktivitas di akun Anda.",
            ),

            _Section(
              "4. Informasi Produk",
              "Kami berusaha memberikan deskripsi dan gambar produk yang akurat. "
              "Namun, FAMADHA tidak menjamin informasi sepenuhnya bebas dari kesalahan.",
            ),

            _Section(
              "5. Harga dan Pembayaran",
              "Harga tercantum dalam mata uang lokal dan sudah termasuk pajak kecuali "
              "dinyatakan lain. Kami menerima berbagai metode pembayaran yang sah.",
            ),

            _Section(
              "6. Pengiriman dan Pengantaran",
              "Pesanan diproses secepat mungkin sesuai metode pengiriman yang dipilih. "
              "Keterlambatan akibat faktor di luar kendali bukan tanggung jawab FAMADHA.",
            ),

            _Section(
              "7. Pengembalian dan Pengembalian Dana",
              "Pengembalian barang mengikuti Kebijakan Pengembalian kami. "
              "Barang harus dalam kondisi asli agar memenuhi syarat pengembalian dana.",
            ),

            _Section(
              "8. Perilaku Pengguna",
              "Pengguna dilarang:\n"
              "- Mengunggah atau menyebarkan konten ilegal atau menyesatkan\n"
              "- Mengakses sistem tanpa izin\n"
              "- Mengganggu operasional situs",
            ),

            _Section(
              "9. Kekayaan Intelektual",
              "Seluruh konten FAMADHA termasuk teks, gambar, logo, dan desain "
              "dilindungi hukum hak cipta dan tidak boleh digunakan tanpa izin tertulis.",
            ),

            _Section(
              "10. Batasan Tanggung Jawab",
              "FAMADHA tidak bertanggung jawab atas kerugian langsung maupun tidak langsung "
              "yang timbul dari penggunaan layanan.",
            ),

            _Section(
              "11. Hubungi Kami",
              "📧 Email: support@famadha.com\n"
              "📞 Telepon: +1-800-555-0199\n"
              "🕘 Senin – Jumat, 09.00 – 18.00",
            ),

            SizedBox(height: 20),

            Center(
              child: Text(
                "PT FAMADHA",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= WIDGET BANTU ================= */

class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  final String text;
  const _Paragraph(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(text),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String content;
  const _Section(this.title, this.content);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(content),
        ],
      ),
    );
  }
}