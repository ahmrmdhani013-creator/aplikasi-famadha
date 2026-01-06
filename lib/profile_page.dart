import 'package:flutter/material.dart';

// ===== IMPORT PAGE =====
import 'home_page.dart';
import 'keranjang.dart';
import 'pesanan.dart';
import 'bantuan_page.dart';
import 'syarat_ketentuan_page.dart';
import 'kebijakan_privasi_page.dart';
import 'buku_alamat_page.dart';
import 'login_page.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: const Color(0xFF2ECC40),
        elevation: 0,
        title: const Text("Profile"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // ================= BODY (FIX OVERFLOW) =================
      body: ListView(
        children: [
          // ================= HEADER =================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 20, bottom: 30),
            color: const Color(0xFF2ECC40),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green.shade800,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EditProfilePage(),
                          ),
                        );
                      },
                      child: const Text("Edit"),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50, color: Colors.green),
                ),
                const SizedBox(height: 8),
                const Text(
                  "nama",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // ================= MENU =================
          _menuItem(
            context,
            title: "pesanan saya",
            subtitle: "lihat pesanan saya",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PesananPage()),
              );
            },
          ),

          _menuItem(
            context,
            title: "buku alamat",
            subtitle: "kelola alamat anda",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BukuAlamatPage()),
              );
            },
          ),

          _menuItem(
            context,
            title: "Notifikasi",
            subtitle: "Lihat notifikasi aplikasi Anda",
            onTap: () {},
          ),

          _menuItem(
            context,
            title: "Bantuan & Dukungan",
            subtitle: "Pertanyaan Umum & Tautan",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BantuanPage()),
              );
            },
          ),

          _menuItem(
            context,
            title: "Syarat & Ketentuan",
            subtitle: "Lihat Syarat Layanan Kami",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SyaratKetentuanPage(),
                ),
              );
            },
          ),

          _menuItem(
            context,
            title: "Kebijakan Privasi",
            subtitle: "Lihat Kebijakan Privasi Kami",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const KebijakanPrivasiPage(),
                ),
              );
            },
          ),

          const Divider(),

          // ================= LOGOUT =================
          ListTile(
            leading: const Icon(Icons.power_settings_new, color: Colors.green),
            title: const Text(
              "Keluar",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),

          const SizedBox(height: 30),

          // ================= FOOTER =================
          Column(
            children: const [
              Icon(Icons.store, size: 28, color: Colors.green),
              SizedBox(height: 4),
              Text(
                "PT FAMADHA",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
            ],
          ),
        ],
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.green.shade900,
        unselectedItemColor: Colors.green.shade400,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const KeranjangPage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }

  // ================= MENU ITEM =================
  Widget _menuItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(fontSize: 12),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          onTap: onTap,
        ),
        const Divider(height: 1),
      ],
    );
  }
}
