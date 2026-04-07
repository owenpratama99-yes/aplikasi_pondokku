import 'package:aplikasi_pondok/pages/daftar_tagihan_page.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/profile_page.dart';
import '../widgets/header_section.dart';
import '../widgets/menu_card.dart';
import '../widgets/feature_grid.dart';
import '../widgets/announcement_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF43A047),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
          if (index == 1) {
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => const DaftarTagihanPage()));
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_outlined),
            activeIcon: Icon(Icons.receipt),
            label: "Tagihan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            // ── HEADER ──────────────────────────────────────────
            const HeaderSection(),

            // ── SALDO & QUICK ACTION ─────────────────────────────
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: MenuCard(),
            ),

            // ── FITUR LAYANAN ────────────────────────────────────
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: FeatureGrid(),
            ),

            // ── PENGUMUMAN ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Pengumuman",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "Lihat Semua",
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF43A047),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  AnnouncementCard(
                    title:
                        "Libur telah usai, kegiatan belajar mengajar akan dimulai besok Senin, 4 Januari 2026.",
                    source: "PONDOK ANNOUNCEMENT",
                    timeAgo: "2 hari lalu",
                    category: "Umum",
                    categoryColor: Color(0xFF43A047),
                  ),
                  AnnouncementCard(
                    title:
                        "Pembayaran syahriyah bulan Januari dibuka mulai 1 Januari 2026. Harap segera melunasi sebelum tanggal 15.",
                    source: "BAGIAN KEUANGAN",
                    timeAgo: "3 hari lalu",
                    category: "Keuangan",
                    categoryColor: Color(0xFFE53935),
                  ),
                  AnnouncementCard(
                    title:
                        "Jadwal ujian akhir semester telah tersedia di papan pengumuman. Persiapkan diri dengan baik.",
                    source: "BAGIAN AKADEMIK",
                    timeAgo: "5 hari lalu",
                    category: "Akademik",
                    categoryColor: Color(0xFF1565C0),
                  ),
                  AnnouncementCard(
                    title:
                        "Kegiatan ekstrakurikuler pramuka akan dilaksanakan setiap Sabtu pukul 07.00 WIB mulai pekan depan.",
                    source: "BAGIAN KEGIATAN",
                    timeAgo: "1 minggu lalu",
                    category: "Kegiatan",
                    categoryColor: Color(0xFFFF6F00),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
