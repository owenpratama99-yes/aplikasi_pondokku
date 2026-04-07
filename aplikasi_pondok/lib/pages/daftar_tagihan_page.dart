import 'package:aplikasi_pondok/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/home_page.dart';

class DaftarTagihanPage extends StatefulWidget {
  const DaftarTagihanPage({super.key});

  @override
  State<DaftarTagihanPage> createState() => _DaftarTagihanPageState();
}

class _DaftarTagihanPageState extends State<DaftarTagihanPage> {
  int selectedTab = 0; // 0 = Semua, 1 = Belum Lunas, 2 = Sudah Lunas
  String searchQuery = '';
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> allTagihan = [
    {
      "title": "Syahriyah Bulan Januari",
      "kategori": "Syahriyah",
      "date": "15 Jan 2024",
      "amount": 700000,
      "isPaid": false,
    },
    {
      "title": "Uang Makan Januari",
      "kategori": "Uang Makan",
      "date": "15 Jan 2024",
      "amount": 500000,
      "isPaid": false,
    },
    {
      "title": "Uang Kegiatan Januari",
      "kategori": "Kegiatan",
      "date": "20 Jan 2024",
      "amount": 150000,
      "isPaid": false,
    },
    {
      "title": "Syahriyah Bulan Desember",
      "kategori": "Syahriyah",
      "date": "15 Des 2023",
      "amount": 700000,
      "isPaid": true,
    },
    {
      "title": "Uang Makan Desember",
      "kategori": "Uang Makan",
      "date": "15 Des 2023",
      "amount": 500000,
      "isPaid": true,
    },
    {
      "title": "Uang Kegiatan Desember",
      "kategori": "Kegiatan",
      "date": "20 Des 2023",
      "amount": 150000,
      "isPaid": true,
    },
    {
      "title": "Syahriyah Bulan November",
      "kategori": "Syahriyah",
      "date": "15 Nov 2023",
      "amount": 700000,
      "isPaid": true,
    },
    {
      "title": "Uang Makan November",
      "kategori": "Uang Makan",
      "date": "15 Nov 2023",
      "amount": 500000,
      "isPaid": true,
    },
  ];

  String formatRupiah(int amount) {
    String result = amount.toString();
    String formatted = '';
    int count = 0;
    for (int i = result.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        formatted = '.$formatted';
      }
      formatted = result[i] + formatted;
      count++;
    }
    return 'Rp. $formatted';
  }

  List<Map<String, dynamic>> get filteredTagihan {
    List<Map<String, dynamic>> data;

    if (selectedTab == 1) {
      data = allTagihan.where((item) => item["isPaid"] == false).toList();
    } else if (selectedTab == 2) {
      data = allTagihan.where((item) => item["isPaid"] == true).toList();
    } else {
      data = allTagihan;
    }

    if (searchQuery.isNotEmpty) {
      data = data
          .where((item) => item["title"]
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase()))
          .toList();
    }

    return data;
  }

  int get totalBelumLunas {
    return allTagihan
        .where((item) => item["isPaid"] == false)
        .fold(0, (sum, item) => sum + (item["amount"] as int));
  }

  int get jumlahBelumLunas {
    return allTagihan.where((item) => item["isPaid"] == false).length;
  }

  int get jumlahLunas {
    return allTagihan.where((item) => item["isPaid"] == true).length;
  }

  Color _kategoriColor(String kategori) {
    switch (kategori) {
      case "Syahriyah":
        return const Color(0xFF5DBB63);
      case "Uang Makan":
        return Colors.orange;
      case "Kegiatan":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String _kategoriSingkat(String kategori) {
    switch (kategori) {
      case "Syahriyah":
        return "SY";
      case "Uang Makan":
        return "UM";
      case "Kegiatan":
        return "KG";
      default:
        return "??";
    }
  }

  void _showDetailBottomSheet(Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(24),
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
              const Text(
                "Detail Tagihan",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // Ikon + Nama
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _kategoriColor(item["kategori"]),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        _kategoriSingkat(item["kategori"]),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["title"],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item["kategori"],
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),

              // Baris detail
              _detailRow("Jatuh Tempo", item["date"]),
              const SizedBox(height: 10),
              _detailRow("Nominal Tagihan", formatRupiah(item["amount"])),
              const SizedBox(height: 10),
              _detailRow(
                "Status",
                item["isPaid"] ? "Sudah Lunas" : "Belum Lunas",
                valueColor: item["isPaid"] ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 24),

              // Tombol aksi (hanya jika belum lunas)
              if (!item["isPaid"])
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF5DBB63)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text(
                          "Tutup",
                          style: TextStyle(color: Color(0xFF5DBB63)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5DBB63),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text("Menuju pembayaran: ${item["title"]}"),
                              backgroundColor: const Color(0xFF5DBB63),
                            ),
                          );
                        },
                        child: const Text(
                          "Bayar",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

              if (item["isPaid"])
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade400,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text(
                      "Tutup",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _tabItem(String title, int index) {
    bool active = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: active ? const Color(0xFF5DBB63) : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            height: 2,
            width: 80,
            color: active ? const Color(0xFF5DBB63) : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _tagihanCard(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () => _showDetailBottomSheet(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _kategoriColor(item["kategori"]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  _kategoriSingkat(item["kategori"]),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["title"],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    "Jatuh tempo: ${item["date"]}",
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    formatRupiah(item["amount"]),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: item["isPaid"] ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: item["isPaid"] ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item["isPaid"] ? "Lunas" : "Belum Lunas",
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
                const SizedBox(height: 8),
                const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFF43A047),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          }
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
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
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: const Color(0xFF5DBB63),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Daftar Tagihan",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // SUMMARY BANNER
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF5DBB63),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Total Belum Lunas",
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          formatRupiah(totalBelumLunas),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const VerticalDivider(color: Colors.white38, thickness: 1),
                  const SizedBox(width: 12),
                  Column(
                    children: [
                      _summaryBadge(
                          "$jumlahBelumLunas", "Belum Lunas", Colors.red),
                      const SizedBox(height: 8),
                      _summaryBadge("$jumlahLunas", "Lunas", Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            // SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() => searchQuery = value);
                },
                decoration: InputDecoration(
                  hintText: "Cari tagihan...",
                  hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                  prefixIcon:
                      const Icon(Icons.search, color: Colors.grey, size: 20),
                  suffixIcon: searchQuery.isNotEmpty
                      ? GestureDetector(
                          onTap: () {
                            searchController.clear();
                            setState(() => searchQuery = '');
                          },
                          child: const Icon(Icons.close,
                              color: Colors.grey, size: 18),
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // TAB FILTER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _tabItem("Semua", 0),
                _tabItem("Belum Lunas", 1),
                _tabItem("Sudah Lunas", 2),
              ],
            ),

            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),

            // LIST
            Expanded(
              child: filteredTagihan.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.receipt_long,
                              size: 60, color: Colors.grey.shade300),
                          const SizedBox(height: 12),
                          Text(
                            "Tidak ada tagihan ditemukan",
                            style: TextStyle(
                                color: Colors.grey.shade400, fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filteredTagihan.length,
                      itemBuilder: (context, index) =>
                          _tagihanCard(filteredTagihan[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryBadge(String count, String label, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            count,
            style: TextStyle(
              color: color == Colors.white ? Colors.white : color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}
