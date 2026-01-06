import 'package:flutter/material.dart';

class KebijakanPrivasiPage extends StatelessWidget {
  const KebijakanPrivasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2ECC40),
        title: const Text("Kebijakan Privasi"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _Title("Kebijakan Privasi – FAMADHA"),

            _Paragraph(
              "Di FAMADHA, privasi Anda sangat penting bagi kami. "
              "Kebijakan Privasi ini menjelaskan bagaimana kami mengumpulkan, "
              "menggunakan, dan melindungi informasi pribadi Anda saat Anda "
              "menggunakan situs web atau aplikasi kami."
            ),

            _SectionTitle("1. Informasi yang Kami Kumpulkan"),
            _SubTitle("Informasi Pribadi"),
            _Bullet(items: [
              "Nama lengkap",
              "Alamat email",
              "Nomor telepon",
              "Alamat pengiriman",
              "Informasi pembayaran (diproses secara aman)",
            ]),

            _SubTitle("Informasi Non-Pribadi"),
            _Bullet(items: [
              "Jenis perangkat",
              "Browser yang digunakan",
              "Alamat IP",
              "Waktu dan durasi akses",
            ]),

            _SectionTitle("2. Cara Kami Menggunakan Informasi Anda"),
            _Bullet(items: [
              "Memproses dan mengirim pesanan Anda",
              "Mengelola akun dan dukungan pelanggan",
              "Mengirimkan pemberitahuan pesanan atau pembaruan akun",
              "Meningkatkan layanan dan pengalaman pengguna",
              "Melakukan analisis dan riset pasar",
            ]),

            _SectionTitle("3. Berbagi dan Pengungkapan Data"),
            _Paragraph(
              "Kami tidak menjual atau menyewakan informasi pribadi Anda kepada pihak ketiga. "
              "Data hanya dibagikan kepada mitra operasional, untuk kepatuhan hukum, "
              "atau untuk melindungi hak dan keamanan."
            ),

            _SectionTitle("4. Cookies dan Teknologi Pelacakan"),
            _Paragraph(
              "Kami menggunakan cookies dan teknologi serupa untuk meningkatkan pengalaman pengguna, "
              "mengingat preferensi, dan meningkatkan kinerja aplikasi. "
              "Anda dapat menonaktifkan cookies melalui pengaturan browser."
            ),

            _SectionTitle("5. Keamanan Data"),
            _Paragraph(
              "Kami menerapkan langkah-langkah keamanan yang wajar untuk melindungi data Anda. "
              "Namun, tidak ada sistem elektronik yang 100% aman."
            ),

            _SectionTitle("6. Privasi Anak"),
            _Paragraph(
              "Kami tidak dengan sengaja mengumpulkan informasi pribadi dari anak-anak di bawah 18 tahun. "
              "Jika ditemukan, data akan segera dihapus."
            ),

            _SectionTitle("7. Perubahan Kebijakan Privasi"),
            _Paragraph(
              "Kebijakan ini dapat diperbarui dari waktu ke waktu. "
              "Perubahan akan diumumkan di halaman ini dan kami mendorong Anda "
              "untuk meninjaunya secara berkala."
            ),

            _SectionTitle("8. Hubungi Kami"),
            _Paragraph(
              "📧 Email: support@famadha.com\n"
              "📞 Telepon: +1-800-555-0199"
            ),

            SizedBox(height: 24),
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

/* ================== WIDGET BANTU ================== */

class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        text,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _SubTitle extends StatelessWidget {
  final String text;
  const _SubTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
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
      padding: const EdgeInsets.only(top: 8),
      child: Text(text),
    );
  }
}

class _Bullet extends StatelessWidget {
  final List<String> items;
  const _Bullet({required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text("• $e"),
              ),
            )
            .toList(),
      ),
    );
  }
}