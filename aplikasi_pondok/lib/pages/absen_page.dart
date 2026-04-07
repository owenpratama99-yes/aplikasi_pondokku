import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/home_page.dart';

class AbsenPage extends StatefulWidget {
  const AbsenPage({super.key});

  @override
  State<AbsenPage> createState() => _AbsenPageState();
}

class _AbsenPageState extends State<AbsenPage> {
  int selectedTab = 0; // 0=Semua, 1=Hadir, 2=Izin, 3=Sakit, 4=Alfa
  int selectedMonth = 0; // index dari daftar bulan

  final List<String> bulanList = [
    "November 2023",
    "Desember 2023",
    "Januari 2024",
  ];

  final Map<String, List<Map<String, dynamic>>> absenPerBulan = {
    "November 2023": [
      {"tanggal": "01", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "02", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "03", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "06", "hari": "Senin", "status": "Sakit", "ket": "Demam"},
      {"tanggal": "07", "hari": "Selasa", "status": "Sakit", "ket": "Demam"},
      {"tanggal": "08", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "09", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "10", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {
        "tanggal": "13",
        "hari": "Senin",
        "status": "Izin",
        "ket": "Keperluan keluarga"
      },
      {"tanggal": "14", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "15", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "16", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "17", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "20", "hari": "Senin", "status": "Alfa", "ket": ""},
      {"tanggal": "21", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "22", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "23", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "24", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "27", "hari": "Senin", "status": "Hadir", "ket": ""},
      {"tanggal": "28", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "29", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "30", "hari": "Kamis", "status": "Hadir", "ket": ""},
    ],
    "Desember 2023": [
      {"tanggal": "01", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "04", "hari": "Senin", "status": "Hadir", "ket": ""},
      {"tanggal": "05", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {
        "tanggal": "06",
        "hari": "Rabu",
        "status": "Izin",
        "ket": "Acara keluarga"
      },
      {"tanggal": "07", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "08", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "11", "hari": "Senin", "status": "Hadir", "ket": ""},
      {"tanggal": "12", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "13", "hari": "Rabu", "status": "Sakit", "ket": "Flu"},
      {"tanggal": "14", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "15", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "18", "hari": "Senin", "status": "Hadir", "ket": ""},
      {"tanggal": "19", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "20", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "21", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "22", "hari": "Jumat", "status": "Hadir", "ket": ""},
    ],
    "Januari 2024": [
      {"tanggal": "02", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "03", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "04", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "05", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {
        "tanggal": "08",
        "hari": "Senin",
        "status": "Izin",
        "ket": "Keperluan pribadi"
      },
      {"tanggal": "09", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "10", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {
        "tanggal": "11",
        "hari": "Kamis",
        "status": "Sakit",
        "ket": "Sakit perut"
      },
      {"tanggal": "12", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "15", "hari": "Senin", "status": "Alfa", "ket": ""},
      {"tanggal": "16", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "17", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "18", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {"tanggal": "19", "hari": "Jumat", "status": "Hadir", "ket": ""},
      {"tanggal": "22", "hari": "Senin", "status": "Hadir", "ket": ""},
      {"tanggal": "23", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "24", "hari": "Rabu", "status": "Hadir", "ket": ""},
      {"tanggal": "25", "hari": "Kamis", "status": "Hadir", "ket": ""},
      {
        "tanggal": "26",
        "hari": "Jumat",
        "status": "Izin",
        "ket": "Acara pondok"
      },
      {"tanggal": "29", "hari": "Senin", "status": "Hadir", "ket": ""},
      {"tanggal": "30", "hari": "Selasa", "status": "Hadir", "ket": ""},
      {"tanggal": "31", "hari": "Rabu", "status": "Hadir", "ket": ""},
    ],
  };

  Color _statusColor(String status) {
    switch (status) {
      case "Hadir":
        return const Color(0xFF43A047);
      case "Izin":
        return const Color(0xFF1565C0);
      case "Sakit":
        return const Color(0xFFFF6F00);
      case "Alfa":
        return const Color(0xFFE53935);
      default:
        return Colors.grey;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case "Hadir":
        return Icons.check_circle_outline;
      case "Izin":
        return Icons.info_outline;
      case "Sakit":
        return Icons.local_hospital_outlined;
      case "Alfa":
        return Icons.cancel_outlined;
      default:
        return Icons.help_outline;
    }
  }

  List<Map<String, dynamic>> get currentData {
    final data = absenPerBulan[bulanList[selectedMonth]] ?? [];
    if (selectedTab == 0) return data;
    final labels = ["", "Hadir", "Izin", "Sakit", "Alfa"];
    return data.where((e) => e["status"] == labels[selectedTab]).toList();
  }

  Map<String, int> get statistik {
    final data = absenPerBulan[bulanList[selectedMonth]] ?? [];
    return {
      "Hadir": data.where((e) => e["status"] == "Hadir").length,
      "Izin": data.where((e) => e["status"] == "Izin").length,
      "Sakit": data.where((e) => e["status"] == "Sakit").length,
      "Alfa": data.where((e) => e["status"] == "Alfa").length,
    };
  }

  int get totalHari => absenPerBulan[bulanList[selectedMonth]]?.length ?? 0;

  double get persenHadir =>
      totalHari == 0 ? 0 : (statistik["Hadir"]! / totalHari);

  Widget _statCard(String label, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.25), width: 1),
        ),
        child: Column(
          children: [
            Text(
              "$count",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pillTab(String label, int index) {
    final bool active = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFFF6F00) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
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

  Widget _absenCard(Map<String, dynamic> item) {
    final String status = item["status"];
    final Color color = _statusColor(status);
    final String ket = item["ket"];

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
              // Left accent
              Container(width: 4, color: color),

              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      // Tanggal box
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item["tanggal"],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                            Text(
                              item["hari"].toString().substring(0, 3),
                              style: TextStyle(
                                fontSize: 10,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item["hari"],
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                            if (ket.isNotEmpty) ...[
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Icon(Icons.notes,
                                      size: 12, color: Colors.grey.shade400),
                                  const SizedBox(width: 4),
                                  Text(
                                    ket,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Status badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: color.withOpacity(0.3), width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(_statusIcon(status), size: 12, color: color),
                            const SizedBox(width: 4),
                            Text(
                              status,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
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
    final stats = statistik;
    final displayed = currentData;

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
                  colors: [Color(0xFFE65100), Color(0xFFFF6F00)],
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
                          "Absen",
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

                  // Kartu kehadiran glassmorphism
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
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.fact_check_outlined,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Persentase Kehadiran",
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 11),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    "${(persenHadir * 100).toStringAsFixed(1)}%",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text(
                                  "Total Hari",
                                  style: TextStyle(
                                      color: Colors.white70, fontSize: 10),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  "$totalHari Hari",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Progress bar kehadiran
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Kehadiran",
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 10)),
                                Text(
                                  "${stats["Hadir"]} / $totalHari hari",
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: persenHadir,
                                minHeight: 8,
                                backgroundColor: Colors.white.withOpacity(0.25),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                    Colors.white),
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

            // ── BODY ─────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // STAT CARDS
                  Row(
                    children: [
                      _statCard(
                          "Hadir", stats["Hadir"]!, const Color(0xFF43A047)),
                      const SizedBox(width: 8),
                      _statCard(
                          "Izin", stats["Izin"]!, const Color(0xFF1565C0)),
                      const SizedBox(width: 8),
                      _statCard(
                          "Sakit", stats["Sakit"]!, const Color(0xFFFF6F00)),
                      const SizedBox(width: 8),
                      _statCard(
                          "Alfa", stats["Alfa"]!, const Color(0xFFE53935)),
                    ],
                  ),

                  const SizedBox(height: 20),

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
                                  ? const Color(0xFFFF6F00).withOpacity(0.1)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chevron_left,
                              color: selectedMonth > 0
                                  ? const Color(0xFFFF6F00)
                                  : Colors.grey.shade400,
                              size: 20,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined,
                                size: 16, color: Color(0xFFFF6F00)),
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
                                  ? const Color(0xFFFF6F00).withOpacity(0.1)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chevron_right,
                              color: selectedMonth < bulanList.length - 1
                                  ? const Color(0xFFFF6F00)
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
                        _pillTab("Hadir", 1),
                        _pillTab("Izin", 2),
                        _pillTab("Sakit", 3),
                        _pillTab("Alfa", 4),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // JUMLAH HASIL
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Daftar Absen",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                        Text(
                          "${displayed.length} data",
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  ),

                  // LIST
                  if (displayed.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            Icon(Icons.event_busy_outlined,
                                size: 60, color: Colors.grey.shade300),
                            const SizedBox(height: 12),
                            Text(
                              "Tidak ada data absen",
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey.shade400),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...displayed.map((item) => _absenCard(item)).toList(),

                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
