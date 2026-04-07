import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/home_page.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  int selectedTab = 0; // 0=Semua, 1=Tagihan, 2=Tabungan, 3=Top Up, 4=Infaq
  int selectedMonth = 2;
  String searchQuery = '';
  final TextEditingController searchCtrl = TextEditingController();

  final List<String> bulanList = [
    "November 2023",
    "Desember 2023",
    "Januari 2024",
  ];

  // Semua data transaksi per bulan
  final Map<String, List<Map<String, dynamic>>> semuaData = {
    "November 2023": [
      {
        "id": "TRX001",
        "tanggal": "30 Nov 2023",
        "kategori": "Tagihan",
        "judul": "Bayar Syahriyah November",
        "keterangan": "Pembayaran penuh",
        "nominal": 700000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX002",
        "tanggal": "28 Nov 2023",
        "kategori": "Tabungan",
        "judul": "Setor Tabungan",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX003",
        "tanggal": "25 Nov 2023",
        "kategori": "Top Up",
        "judul": "Top Up Saldo",
        "keterangan": "Via Bank BRI",
        "nominal": 200000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX004",
        "tanggal": "20 Nov 2023",
        "kategori": "Tabungan",
        "judul": "Tarik Tabungan",
        "keterangan": "Keperluan pribadi",
        "nominal": 100000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX005",
        "tanggal": "15 Nov 2023",
        "kategori": "Tagihan",
        "judul": "Cicil Uang Makan November",
        "keterangan": "Cicilan pertama",
        "nominal": 250000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX006",
        "tanggal": "10 Nov 2023",
        "kategori": "Tabungan",
        "judul": "Setor Tabungan",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX007",
        "tanggal": "05 Nov 2023",
        "kategori": "Top Up",
        "judul": "Top Up Saldo",
        "keterangan": "Via QRIS",
        "nominal": 100000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX100",
        "tanggal": "27 Nov 2023",
        "kategori": "Infaq",
        "judul": "Infaq Masjid",
        "keterangan": "Jumat berkah",
        "nominal": 20000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
    ],
    "Desember 2023": [
      {
        "id": "TRX008",
        "tanggal": "29 Des 2023",
        "kategori": "Tabungan",
        "judul": "Setor Tabungan Akhir Tahun",
        "keterangan": "Setoran akhir tahun",
        "nominal": 100000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX009",
        "tanggal": "25 Des 2023",
        "kategori": "Top Up",
        "judul": "Top Up Saldo",
        "keterangan": "Via Virtual Account",
        "nominal": 300000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX010",
        "tanggal": "20 Des 2023",
        "kategori": "Tagihan",
        "judul": "Bayar SPP Desember",
        "keterangan": "Pembayaran penuh",
        "nominal": 1000000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX011",
        "tanggal": "15 Des 2023",
        "kategori": "Tabungan",
        "judul": "Tarik Tabungan",
        "keterangan": "Beli perlengkapan",
        "nominal": 150000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX012",
        "tanggal": "10 Des 2023",
        "kategori": "Tagihan",
        "judul": "Bayar Uang Makan Desember",
        "keterangan": "Pembayaran penuh",
        "nominal": 500000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX013",
        "tanggal": "08 Des 2023",
        "kategori": "Tabungan",
        "judul": "Setor Tabungan",
        "keterangan": "Bonus dari orang tua",
        "nominal": 200000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX014",
        "tanggal": "03 Des 2023",
        "kategori": "Top Up",
        "judul": "Top Up Saldo",
        "keterangan": "Via Bank Mandiri",
        "nominal": 150000,
        "tipe": "Masuk",
        "status": "Gagal",
      },
      {
        "id": "TRX101",
        "tanggal": "15 Des 2023",
        "kategori": "Infaq",
        "judul": "Infaq Jumat",
        "keterangan": "Masjid pondok",
        "nominal": 30000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
    ],
    "Januari 2024": [
      {
        "id": "TRX015",
        "tanggal": "30 Jan 2024",
        "kategori": "Tagihan",
        "judul": "Cicil Syahriyah Januari",
        "keterangan": "Cicilan kedua",
        "nominal": 350000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX016",
        "tanggal": "26 Jan 2024",
        "kategori": "Tabungan",
        "judul": "Tarik Tabungan",
        "keterangan": "Jajan mingguan",
        "nominal": 50000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX017",
        "tanggal": "22 Jan 2024",
        "kategori": "Top Up",
        "judul": "Top Up Saldo",
        "keterangan": "Via QRIS",
        "nominal": 500000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX018",
        "tanggal": "19 Jan 2024",
        "kategori": "Tabungan",
        "judul": "Setor Tabungan",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX019",
        "tanggal": "15 Jan 2024",
        "kategori": "Tagihan",
        "judul": "Cicil Syahriyah Januari",
        "keterangan": "Cicilan pertama",
        "nominal": 350000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX020",
        "tanggal": "12 Jan 2024",
        "kategori": "Tabungan",
        "judul": "Setor Tabungan",
        "keterangan": "Kiriman orang tua",
        "nominal": 300000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX021",
        "tanggal": "10 Jan 2024",
        "kategori": "Tabungan",
        "judul": "Tarik Tabungan",
        "keterangan": "Keperluan buku",
        "nominal": 75000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX022",
        "tanggal": "05 Jan 2024",
        "kategori": "Top Up",
        "judul": "Top Up Saldo",
        "keterangan": "Via Bank BRI",
        "nominal": 200000,
        "tipe": "Masuk",
        "status": "Berhasil",
      },
      {
        "id": "TRX102",
        "tanggal": "19 Jan 2024",
        "kategori": "Infaq",
        "judul": "Infaq Jumat",
        "keterangan": "Sedekah rutin",
        "nominal": 25000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX103",
        "tanggal": "25 Jan 2024",
        "kategori": "Infaq",
        "judul": "Infaq Pembangunan",
        "keterangan": "Pembangunan asrama baru",
        "nominal": 100000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
      {
        "id": "TRX104",
        "tanggal": "28 Jan 2024",
        "kategori": "Infaq",
        "judul": "Infaq Kesehatan",
        "keterangan": "Donasi untuk pusat kesehatan",
        "nominal": 50000,
        "tipe": "Keluar",
        "status": "Berhasil",
      },
    ],
  };

  // ── Getter filtered ──────────────────────────────────────────
  List<Map<String, dynamic>> get filteredData {
    var data = semuaData[bulanList[selectedMonth]] ?? [];

    // filter tab kategori
    if (selectedTab == 1) {
      data = data.where((e) => e['kategori'] == 'Tagihan').toList();
    } else if (selectedTab == 2) {
      data = data.where((e) => e['kategori'] == 'Tabungan').toList();
    } else if (selectedTab == 3) {
      data = data.where((e) => e['kategori'] == 'Top Up').toList();
    } else if (selectedTab == 4) {
      data = data.where((e) => e['kategori'] == 'Infaq').toList();
    }

    // filter search
    if (searchQuery.isNotEmpty) {
      data = data
          .where((e) =>
              e['judul']
                  .toString()
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()) ||
              e['keterangan']
                  .toString()
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()))
          .toList();
    }

    return data;
  }

  int get totalMasuk {
    final data = semuaData[bulanList[selectedMonth]] ?? [];
    return data
        .where((e) => e['tipe'] == 'Masuk' && e['status'] == 'Berhasil')
        .fold(0, (sum, e) => sum + (e['nominal'] as int));
  }

  int get totalKeluar {
    final data = semuaData[bulanList[selectedMonth]] ?? [];
    return data
        .where((e) => e['tipe'] == 'Keluar' && e['status'] == 'Berhasil')
        .fold(0, (sum, e) => sum + (e['nominal'] as int));
  }

  int get totalTransaksi {
    return (semuaData[bulanList[selectedMonth]] ?? []).length;
  }

  // ── Helpers ──────────────────────────────────────────────────
  String formatRupiah(int amount) {
    if (amount == 0) return "Rp. 0";
    String result = amount.toString();
    String formatted = '';
    int count = 0;
    for (int i = result.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) formatted = '.$formatted';
      formatted = result[i] + formatted;
      count++;
    }
    return 'Rp. $formatted';
  }

Color _kategoriColor(String kategori) {
  switch (kategori) {
    case 'Tagihan':
      return const Color(0xFFE53935);
    case 'Tabungan':
      return const Color(0xFF6A1B9A);
    case 'Top Up':
      return const Color(0xFF1565C0);
    case 'Infaq':
      return const Color(0xFF2E7D32); // hijau islami
    default:
      return Colors.grey;
  }
}

  IconData _kategoriIcon(String kategori, String tipe) {
  switch (kategori) {
    case 'Tagihan':
      return Icons.receipt_long_outlined;
    case 'Tabungan':
      return tipe == 'Masuk'
          ? Icons.arrow_downward_rounded
          : Icons.arrow_upward_rounded;
    case 'Top Up':
      return Icons.account_balance_wallet_outlined;
    case 'Infaq':
      return Icons.volunteer_activism_outlined;
    default:
      return Icons.swap_horiz;
  }
}

  // ── Detail bottom sheet ──────────────────────────────────────
  void _showDetail(Map<String, dynamic> item) {
    final Color color = _kategoriColor(item['kategori']);
    final bool isMasuk = item['tipe'] == 'Masuk';
    final bool isGagal = item['status'] == 'Gagal';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Ikon besar
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withOpacity(0.25), width: 1.5),
              ),
              child: Icon(
                _kategoriIcon(item['kategori'], item['tipe']),
                color: color,
                size: 30,
              ),
            ),
            const SizedBox(height: 14),

            // Nominal besar
            Text(
              '${isMasuk ? "+" : "-"} ${formatRupiah(item['nominal'])}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isGagal
                    ? Colors.grey
                    : (isMasuk
                        ? const Color(0xFF43A047)
                        : const Color(0xFFE53935)),
              ),
            ),
            const SizedBox(height: 6),

            // Judul
            Text(
              item['judul'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 4),

            // Status badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isGagal ? Colors.red.shade50 : const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isGagal
                        ? Icons.cancel_outlined
                        : Icons.check_circle_outline,
                    size: 14,
                    color: isGagal ? Colors.red : const Color(0xFF43A047),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item['status'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isGagal ? Colors.red : const Color(0xFF43A047),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),

            // Detail rows
            _detailRow('ID Transaksi', item['id']),
            const SizedBox(height: 10),
            _detailRow('Tanggal', item['tanggal']),
            const SizedBox(height: 10),
            _detailRow('Kategori', item['kategori']),
            const SizedBox(height: 10),
            _detailRow('Keterangan', item['keterangan']),
            const SizedBox(height: 10),
            _detailRow('Jenis', item['tipe']),
            const SizedBox(height: 24),

            // Tombol tutup
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'Tutup',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A2E)),
          ),
        ),
      ],
    );
  }

  // ── Pill tab ─────────────────────────────────────────────────
  Widget _pillTab(String label, int index) {
    final bool active = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF1565C0) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: const Color(0xFF1565C0).withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: active ? Colors.white : Colors.grey.shade500,
          ),
        ),
      ),
    );
  }

  // ── Transaksi card ───────────────────────────────────────────
  Widget _transaksiCard(Map<String, dynamic> item) {
    final Color color = _kategoriColor(item['kategori']);
    final bool isMasuk = item['tipe'] == 'Masuk';
    final bool isGagal = item['status'] == 'Gagal';
    final Color nominalColor = isGagal
        ? Colors.grey
        : (isMasuk ? const Color(0xFF43A047) : const Color(0xFFE53935));

    return GestureDetector(
      onTap: () => _showDetail(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Left accent bar
                Container(width: 4, color: isGagal ? Colors.grey : color),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        // Ikon
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: (isGagal ? Colors.grey : color)
                                .withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            _kategoriIcon(item['kategori'], item['tipe']),
                            color: isGagal ? Colors.grey : color,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item['judul'],
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1A2E),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  // Kategori badge
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: (isGagal ? Colors.grey : color)
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      item['kategori'],
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                        color: isGagal ? Colors.grey : color,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Icon(Icons.calendar_today_outlined,
                                      size: 10, color: Colors.grey.shade400),
                                  const SizedBox(width: 3),
                                  Flexible(
                                    child: Text(
                                      item['tanggal'],
                                      style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey.shade500),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              if (isGagal)
                                Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.error_outline,
                                          size: 10, color: Colors.red),
                                      const SizedBox(width: 3),
                                      Text(
                                        'Transaksi Gagal',
                                        style: TextStyle(
                                            fontSize: 9,
                                            color: Colors.red.shade400),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Nominal + chevron
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${isMasuk ? "+" : "-"} ${formatRupiah(item['nominal'])}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: nominalColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Icon(Icons.chevron_right,
                                size: 16, color: Colors.grey.shade300),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayed = filteredData;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: Column(
          children: [
            // ── HEADER GRADIENT ──────────────────────────────────
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  // Back + judul
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const HomePage()),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.arrow_back_ios_new,
                                color: Colors.white, size: 18),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Riwayat Transaksi",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Kartu statistik glassmorphism
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Total transaksi
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.receipt_long,
                                    color: Colors.white, size: 20),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '$totalTransaksi',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Transaksi',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        Container(
                            width: 1,
                            height: 60,
                            color: Colors.white.withOpacity(0.25)),

                        // Total masuk
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.arrow_downward_rounded,
                                    color: Colors.greenAccent, size: 20),
                              ),
                              const SizedBox(height: 6),
                              FittedBox(
                                child: Text(
                                  formatRupiah(totalMasuk),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Text(
                                'Total Masuk',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        Container(
                            width: 1,
                            height: 60,
                            color: Colors.white.withOpacity(0.25)),

                        // Total keluar
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.arrow_upward_rounded,
                                    color: Colors.redAccent, size: 20),
                              ),
                              const SizedBox(height: 6),
                              FittedBox(
                                child: Text(
                                  formatRupiah(totalKeluar),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Text(
                                'Total Keluar',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── BODY ─────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // PILIH BULAN
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: selectedMonth > 0
                              ? () => setState(() {
                                    selectedMonth--;
                                    selectedTab = 0;
                                    searchCtrl.clear();
                                    searchQuery = '';
                                  })
                              : null,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: selectedMonth > 0
                                  ? const Color(0xFF1565C0).withOpacity(0.1)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chevron_left,
                              color: selectedMonth > 0
                                  ? const Color(0xFF1565C0)
                                  : Colors.grey.shade400,
                              size: 20,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined,
                                size: 16, color: Color(0xFF1565C0)),
                            const SizedBox(width: 8),
                            Text(
                              bulanList[selectedMonth],
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: selectedMonth < bulanList.length - 1
                              ? () => setState(() {
                                    selectedMonth++;
                                    selectedTab = 0;
                                    searchCtrl.clear();
                                    searchQuery = '';
                                  })
                              : null,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: selectedMonth < bulanList.length - 1
                                  ? const Color(0xFF1565C0).withOpacity(0.1)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chevron_right,
                              color: selectedMonth < bulanList.length - 1
                                  ? const Color(0xFF1565C0)
                                  : Colors.grey.shade400,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // SEARCH BAR
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border:
                          Border.all(color: Colors.grey.shade200, width: 1.2),
                    ),
                    child: TextField(
                      controller: searchCtrl,
                      onChanged: (v) => setState(() => searchQuery = v),
                      style: const TextStyle(fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Cari transaksi...',
                        hintStyle:
                            const TextStyle(fontSize: 13, color: Colors.grey),
                        prefixIcon: const Icon(Icons.search,
                            color: Colors.grey, size: 20),
                        suffixIcon: searchQuery.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  searchCtrl.clear();
                                  setState(() => searchQuery = '');
                                },
                                child: const Icon(Icons.close,
                                    color: Colors.grey, size: 18),
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // PILL TABS
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          _pillTab('Semua', 0),
                          _pillTab('Tagihan', 1),
                          _pillTab('Tabungan', 2),
                          _pillTab('Top Up', 3),
                          _pillTab('Infaq', 4),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Header list
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Daftar Transaksi',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      Text(
                        '${displayed.length} transaksi',
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade500),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // LIST atau kosong
                  if (displayed.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            Icon(Icons.history_toggle_off,
                                size: 60, color: Colors.grey.shade300),
                            const SizedBox(height: 12),
                            Text(
                              'Tidak ada transaksi ditemukan',
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey.shade400),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...displayed.map((item) => _transaksiCard(item)).toList(),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
