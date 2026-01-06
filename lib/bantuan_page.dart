import 'package:flutter/material.dart';

class BantuanPage extends StatelessWidget {
  const BantuanPage({super.key});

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
        title: const Text("Bantuan & Dukungan"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= JUDUL =================
            const Text(
              "Bantuan & Dukungan - FAMADHA",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              "Selamat datang di halaman Bantuan & Dukungan famadha!\n"
              "Kami siap membantu Anda dengan pertanyaan atau kendala "
              "yang mungkin Anda hadapi.\n\n"
              "Baca FAQ di bawah untuk menemukan jawaban cepat. "
              "Jika masih membutuhkan bantuan, hubungi kami melalui "
              "kontak yang tersedia.",
              style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 20),

            // ================= FAQ =================
            const Text(
              "Pertanyaan yang Sering Diajukan (FAQ)",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            _faqItem(
              "1. Status Pesanan",
              "Bagaimana cara memeriksa status pesanan saya?\n"
              "Anda dapat melihat status pesanan Anda dengan masuk "
              "ke menu Pesanan Saya pada aplikasi famadha.",
            ),

            _faqItem(
              "2. Pengembalian & Penukaran",
              "Apakah saya bisa melakukan pengembalian barang?\n"
              "Kami menerima pengembalian dalam waktu 30 hari "
              "setelah pembelian jika barang masih dalam kondisi baik.",
            ),

            _faqItem(
              "3. Metode Pembayaran",
              "Metode pembayaran apa saja yang Anda terima?\n"
              "Kami menerima kartu kredit, kartu debit, PayPal, "
              "dan pembayaran melalui aplikasi.",
            ),

            _faqItem(
              "4. Informasi Pengiriman",
              "Pilihan pengiriman apa saja yang tersedia?\n"
              "Kami menyediakan pengiriman standar, ekspres, "
              "dan pengiriman di hari yang sama.",
            ),

            _faqItem(
              "5. Manajemen Akun",
              "Bagaimana cara membuat akun?\n"
              "Anda dapat membuat akun dengan mengklik tombol "
              "Daftar di halaman login.",
            ),

            const SizedBox(height: 20),

            // ================= HUBUNGI KAMI =================
            const Text(
              "Hubungi Kami",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            _contactItem(
              Icons.phone,
              "Dukungan Telepon",
              "Hubungi kami di: +1 800-555-0199\n"
              "Jam Operasional: Senin - Jumat, 09.00 - 18.00 WIB",
            ),

            _contactItem(
              Icons.email,
              "Dukungan Email",
              "Kirim email ke: support@famadha.com\n"
              "Kami akan merespons dalam 24 jam.",
            ),

            const SizedBox(height: 20),

            // ================= MASUKAN =================
            const Text(
              "Masukan",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              "Kami menghargai masukan Anda!\n"
              "Jika ada masalah atau saran, silakan hubungi kami.\n\n"
              "Terima kasih telah memilih famadha. "
              "Kami berkomitmen untuk memberikan pelayanan terbaik.",
              style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 30),

            const Center(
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

  // ================= FAQ ITEM =================
  Widget _faqItem(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // ================= CONTACT ITEM =================
  Widget _contactItem(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.green.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(desc),
              ],
            ),
          ),
        ],
      ),
    );
  }
}