import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/angsuran_page.dart';
import 'package:aplikasi_pondok/pages/absen_page.dart';
import 'package:aplikasi_pondok/pages/tabungan_page.dart';
import 'package:aplikasi_pondok/pages/raport_page.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  Widget buildFeature(
    BuildContext context,
    IconData icon,
    String title,
    Color color, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 8,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Section Header ─────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Fitur Layanan',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
            Text(
              'Lihat Semua',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF43A047),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // ── Feature Grid ───────────────────────────────────────
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 0,
          children: [
            buildFeature(
              context,
              Icons.account_balance_wallet_outlined,
              'Angsuran',
              const Color(0xFF43A047),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AngsuranPage(),
                  ),
                );
              },
            ),
            buildFeature(
              context,
              Icons.check_circle_outline,
              'Absen',
              const Color(0xFFFF6F00),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AbsenPage(),
                  ),
                );
              },
            ),
            buildFeature(
              context,
              Icons.menu_book_outlined,
              'Raport',
              const Color(0xFF1565C0),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RaportPage(),
                  ),
                );
              },
            ),
            buildFeature(
              context,
              Icons.savings_outlined,
              'Tabungan',
              const Color(0xFF6A1B9A),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TabunganPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
