import 'package:flutter/material.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  String metode = "BRI";

  final List<Map<String, dynamic>> tagihan = [
    {
      "title": "Syahriyah Bulan Januari",
      "date": "15 Jan 2024",
      "amount": 700000,
      "selected": false,
    },
    {
      "title": "Uang Makan Januari",
      "date": "15 Jan 2024",
      "amount": 500000,
      "selected": false,
    },
  ];

  int get totalBayar {
    return tagihan
        .where((item) => item["selected"] == true)
        .fold(0, (sum, item) => sum + (item["amount"] as int));
  }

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

  Widget tagihanCheckCard(int index) {
    final item = tagihan[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: item["selected"] == true
              ? const Color(0xFF5DBB63)
              : Colors.transparent,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
        ],
      ),
      child: Row(
        children: [
          Checkbox(
            value: item["selected"],
            activeColor: const Color(0xFF5DBB63),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            onChanged: (value) {
              setState(() {
                tagihan[index]["selected"] = value;
              });
            },
          ),
          const SizedBox(width: 4),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF5DBB63),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                "MS",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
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
                const SizedBox(height: 4),
                Text(
                  formatRupiah(item["amount"]),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget metodeItem(String value, String label, IconData icon) {
    bool isActive = metode == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          metode = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? const Color(0xFF5DBB63) : Colors.grey.shade300,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade100, blurRadius: 4),
          ],
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isActive ? const Color(0xFF5DBB63) : Colors.grey,
                size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isActive ? const Color(0xFF5DBB63) : Colors.black87,
                ),
              ),
            ),
            Radio(
              value: value,
              groupValue: metode,
              activeColor: const Color(0xFF5DBB63),
              onChanged: (val) {
                setState(() {
                  metode = val.toString();
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  void _konfirmasiBayar() {
    if (totalBayar == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pilih minimal satu tagihan terlebih dahulu."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Konfirmasi Pembayaran",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Rincian pembayaran:"),
            const SizedBox(height: 10),
            ...tagihan
                .where((item) => item["selected"] == true)
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item["title"],
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                        Text(
                          formatRupiah(item["amount"]),
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  formatRupiah(totalBayar),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5DBB63),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Text("Metode: ",
                    style: TextStyle(fontSize: 13, color: Colors.grey)),
                Text(
                  metode,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5DBB63),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Pembayaran berhasil diproses!"),
                  backgroundColor: Color(0xFF5DBB63),
                ),
              );
              setState(() {
                for (var item in tagihan) {
                  item["selected"] = false;
                }
              });
            },
            child: const Text("Bayar Sekarang"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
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
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Pembayaran",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // TAGIHAN
                  const Text(
                    "Pilih Tagihan yang Akan Dibayar",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(tagihan.length, (i) => tagihanCheckCard(i)),

                  const SizedBox(height: 10),

                  // METODE PEMBAYARAN
                  const Text(
                    "Metode Pembayaran",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  metodeItem("BRI", "Bank BRI", Icons.account_balance),
                  metodeItem(
                      "SALDO", "Saldo Anda", Icons.account_balance_wallet),
                  metodeItem("QRIS", "QRIS", Icons.qr_code_scanner),

                  const SizedBox(height: 10),

                  // RINGKASAN
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Ringkasan Pembayaran",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...tagihan
                            .where((item) => item["selected"] == true)
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item["title"],
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                    ),
                                    Text(
                                      formatRupiah(item["amount"]),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                        if (tagihan.any((item) => item["selected"] == true))
                          const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Total Pembayaran",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              formatRupiah(totalBayar),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF5DBB63),
                              ),
                            ),
                          ],
                        ),
                        if (tagihan.every((item) => item["selected"] == false))
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              "Belum ada tagihan yang dipilih.",
                              style:
                                  TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),

            // TOMBOL BAYAR
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5DBB63),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: _konfirmasiBayar,
                  child: const Text(
                    "BAYAR SEKARANG",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
