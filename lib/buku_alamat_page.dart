import 'package:flutter/material.dart';

class BukuAlamatPage extends StatelessWidget {
  const BukuAlamatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2ECC40),
        title: const Text("Buku alamat"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Buku alamat",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // ===== Alamat Lengkap =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Alamat lengkap termasuk nomor rumah/lantai/blok",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ===== Tanda Lokasi =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Tanda lokasi (Opsional)",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== SIMPAN =====
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade800,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  // simpan alamat
                },
                child: const Text(
                  "SIMPAN ALAMAT",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const Spacer(),

            // ===== TAMBAH ALAMAT BARU =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade900,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  // tambah alamat baru
                },
                child: const Text(
                  "TAMBAH ALAMAT BARU",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}