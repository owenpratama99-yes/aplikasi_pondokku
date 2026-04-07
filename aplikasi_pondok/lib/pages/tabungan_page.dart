import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:aplikasi_pondok/pages/home_page.dart';

class TabunganPage extends StatefulWidget {
  const TabunganPage({super.key});

  @override
  State<TabunganPage> createState() => _TabunganPageState();
}

class _TabunganPageState extends State<TabunganPage> {
  int selectedTab = 0; // 0=Semua, 1=Setor, 2=Tarik
  int selectedMonth = 2; // default Januari 2024

  final List<String> bulanList = [
    "November 2023",
    "Desember 2023",
    "Januari 2024",
  ];

  // Riwayat transaksi per bulan
  final Map<String, List<Map<String, dynamic>>> riwayatPerBulan = {
    "November 2023": [
      {
        "tanggal": "03",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 350000,
      },
      {
        "tanggal": "10",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 400000,
      },
      {
        "tanggal": "17",
        "hari": "Jumat",
        "jenis": "Tarik",
        "keterangan": "Keperluan pribadi",
        "nominal": 100000,
        "saldo": 300000,
      },
      {
        "tanggal": "24",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 350000,
      },
    ],
    "Desember 2023": [
      {
        "tanggal": "01",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 400000,
      },
      {
        "tanggal": "08",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Bonus dari orang tua",
        "nominal": 200000,
        "saldo": 600000,
      },
      {
        "tanggal": "15",
        "hari": "Jumat",
        "jenis": "Tarik",
        "keterangan": "Beli perlengkapan",
        "nominal": 150000,
        "saldo": 450000,
      },
      {
        "tanggal": "22",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 500000,
      },
      {
        "tanggal": "29",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran akhir tahun",
        "nominal": 100000,
        "saldo": 600000,
      },
    ],
    "Januari 2024": [
      {
        "tanggal": "05",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 650000,
      },
      {
        "tanggal": "10",
        "hari": "Rabu",
        "jenis": "Tarik",
        "keterangan": "Keperluan buku",
        "nominal": 75000,
        "saldo": 575000,
      },
      {
        "tanggal": "12",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Kiriman orang tua",
        "nominal": 300000,
        "saldo": 875000,
      },
      {
        "tanggal": "19",
        "hari": "Jumat",
        "jenis": "Setor",
        "keterangan": "Setoran rutin",
        "nominal": 50000,
        "saldo": 925000,
      },
      {
        "tanggal": "26",
        "hari": "Jumat",
        "jenis": "Tarik",
        "keterangan": "Jajan mingguan",
        "nominal": 50000,
        "saldo": 875000,
      },
    ],
  };

  // Saldo terkini (dari transaksi terakhir bulan terbaru)
  int get saldoTerkini {
    final data = riwayatPerBulan["Januari 2024"] ?? [];
    if (data.isEmpty) return 0;
    return data.last["saldo"] as int;
  }

  List<Map<String, dynamic>> get currentData {
    final data = riwayatPerBulan[bulanList[selectedMonth]] ?? [];
    final reversed = data.reversed.toList();
    if (selectedTab == 0) return reversed;
    final labels = ["", "Setor", "Tarik"];
    return reversed.where((e) => e["jenis"] == labels[selectedTab]).toList();
  }

  int get totalSetorBulanIni {
    final data = riwayatPerBulan[bulanList[selectedMonth]] ?? [];
    return data
        .where((e) => e["jenis"] == "Setor")
        .fold(0, (sum, e) => sum + (e["nominal"] as int));
  }

  int get totalTarikBulanIni {
    final data = riwayatPerBulan[bulanList[selectedMonth]] ?? [];
    return data
        .where((e) => e["jenis"] == "Tarik")
        .fold(0, (sum, e) => sum + (e["nominal"] as int));
  }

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

  // ── Dialog Setor / Tarik ────────────────────────────────────────
  void _showTransaksiDialog(String jenis) {
    final TextEditingController nominalCtrl = TextEditingController();
    final TextEditingController keteranganCtrl = TextEditingController();
    final Color color =
        jenis == "Setor" ? const Color(0xFF43A047) : const Color(0xFFE53935);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                const SizedBox(height: 20),

                // Judul
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        jenis == "Setor"
                            ? Icons.arrow_downward_rounded
                            : Icons.arrow_upward_rounded,
                        color: color,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "$jenis Tabungan",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Saldo saat ini
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6A1B9A).withOpacity(0.06),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF6A1B9A).withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Saldo Tabungan",
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      Text(
                        formatRupiah(saldoTerkini),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6A1B9A),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Input nominal
                const Text(
                  "Nominal",
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E)),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200, width: 1.2),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomLeft: Radius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Rp",
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: nominalCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold),
                          decoration: const InputDecoration(
                            hintText: "0",
                            hintStyle: TextStyle(color: Colors.grey),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 14, vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Input keterangan
                const Text(
                  "Keterangan (Opsional)",
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E)),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200, width: 1.2),
                  ),
                  child: TextField(
                    controller: keteranganCtrl,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: "Tambahkan keterangan...",
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(14),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Tombol konfirmasi
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      final nominal = int.tryParse(nominalCtrl.text) ?? 0;
                      if (nominal == 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Masukkan nominal terlebih dahulu."),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "$jenis ${formatRupiah(nominal)} berhasil diproses!"),
                          backgroundColor: color,
                        ),
                      );
                    },
                    child: Text(
                      "Konfirmasi $jenis",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Widgets ─────────────────────────────────────────────────────

  Widget _pillTab(String label, int index) {
    final bool active = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF6A1B9A) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: const Color(0xFF6A1B9A).withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    )
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: active ? Colors.white : Colors.grey.shade500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _transaksiCard(Map<String, dynamic> item) {
    final String jenis = item["jenis"];
    final bool isSetor = jenis == "Setor";
    final Color color =
        isSetor ? const Color(0xFF43A047) : const Color(0xFFE53935);

    return Container(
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
              Container(width: 4, color: color),

              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      // Ikon jenis
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isSetor
                                  ? Icons.arrow_downward_rounded
                                  : Icons.arrow_upward_rounded,
                              color: color,
                              size: 20,
                            ),
                            Text(
                              item["tanggal"],
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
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
                              item["keterangan"],
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Icon(Icons.calendar_today_outlined,
                                    size: 10, color: Colors.grey.shade400),
                                const SizedBox(width: 4),
                                Text(
                                  "${item["hari"]}, ${item["tanggal"]} ${bulanList[selectedMonth]}",
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Nominal + saldo
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${isSetor ? "+" : "-"} ${formatRupiah(item["nominal"])}",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            formatRupiah(item["saldo"]),
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayed = currentData;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: Column(
          children: [
            // ── HEADER GRADIENT ────────────────────────────────
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A148C), Color(0xFF6A1B9A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  // Baris back + judul
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HomePage(),
                            ),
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
                          "Tabungan",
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

                  // Kartu saldo utama (glassmorphism)
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                        width: 1.2,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.savings_outlined,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Total Tabungan",
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    formatRupiah(saldoTerkini),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Divider
                        Container(
                          height: 1,
                          color: Colors.white.withOpacity(0.2),
                        ),
                        const SizedBox(height: 14),

                        // Setoran & Penarikan bulan ini
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.arrow_downward_rounded,
                                      color: Colors.greenAccent,
                                      size: 16,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Setor",
                                        style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 10),
                                      ),
                                      Text(
                                        formatRupiah(totalSetorBulanIni),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 32,
                              color: Colors.white.withOpacity(0.3),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.arrow_upward_rounded,
                                        color: Colors.redAccent,
                                        size: 16,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Tarik",
                                          style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 10),
                                        ),
                                        Text(
                                          formatRupiah(totalTarikBulanIni),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── BODY ───────────────────────────────────────────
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
                                  })
                              : null,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: selectedMonth > 0
                                  ? const Color(0xFF6A1B9A).withOpacity(0.1)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chevron_left,
                              color: selectedMonth > 0
                                  ? const Color(0xFF6A1B9A)
                                  : Colors.grey.shade400,
                              size: 20,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined,
                                size: 16, color: Color(0xFF6A1B9A)),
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
                                  })
                              : null,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: selectedMonth < bulanList.length - 1
                                  ? const Color(0xFF6A1B9A).withOpacity(0.1)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chevron_right,
                              color: selectedMonth < bulanList.length - 1
                                  ? const Color(0xFF6A1B9A)
                                  : Colors.grey.shade400,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // PILL TABS
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        _pillTab("Semua", 0),
                        _pillTab("Setor", 1),
                        _pillTab("Tarik", 2),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // HEADER RIWAYAT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Riwayat Transaksi",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      Text(
                        "${displayed.length} transaksi",
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade500),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // LIST
                  if (displayed.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            Icon(Icons.savings_outlined,
                                size: 60, color: Colors.grey.shade300),
                            const SizedBox(height: 12),
                            Text(
                              "Tidak ada transaksi",
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey.shade400),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...displayed.map((item) => _transaksiCard(item)).toList(),

                  const SizedBox(height: 8),
                ],
              ),
            ),

            // ── TOMBOL SETOR & TARIK ────────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Tombol SETOR
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A047),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () => _showTransaksiDialog("Setor"),
                        icon: const Icon(Icons.arrow_downward_rounded,
                            color: Colors.white, size: 18),
                        label: const Text(
                          "Setor",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Tombol TARIK
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE53935),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () => _showTransaksiDialog("Tarik"),
                        icon: const Icon(Icons.arrow_upward_rounded,
                            color: Colors.white, size: 18),
                        label: const Text(
                          "Tarik",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
