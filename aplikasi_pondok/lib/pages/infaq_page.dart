import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InfaqPage extends StatefulWidget {
  const InfaqPage({super.key});

  @override
  State<InfaqPage> createState() => _InfaqPageState();
}

class _InfaqPageState extends State<InfaqPage> {
  int selectedProgram = 0;
  String metode = "SALDO";
  int nominalValue = 0;
  final TextEditingController nominalCtrl = TextEditingController();

  final List<Map<String, dynamic>> programList = [
    {
      "id": 0,
      "nama": "Infaq Masjid",
      "deskripsi": "Untuk pembangunan & operasional masjid pondok",
      "icon": Icons.mosque_outlined,
      "color": Color(0xFFE91E63),
      "terkumpul": 4750000,
      "target": 10000000,
    },
    {
      "id": 1,
      "nama": "Infaq Pendidikan",
      "deskripsi": "Beasiswa & sarana belajar santri kurang mampu",
      "icon": Icons.menu_book_outlined,
      "color": Color(0xFF1565C0),
      "terkumpul": 2300000,
      "target": 5000000,
    },
    {
      "id": 2,
      "nama": "Infaq Sosial",
      "deskripsi": "Bantuan sosial untuk santri & warga sekitar",
      "icon": Icons.favorite_outline,
      "color": Color(0xFF43A047),
      "terkumpul": 1800000,
      "target": 3000000,
    },
    {
      "id": 3,
      "nama": "Infaq Bebas",
      "deskripsi": "Infaq umum sesuai keikhlasan hati",
      "icon": Icons.volunteer_activism_outlined,
      "color": Color(0xFFFF6F00),
      "terkumpul": 6200000,
      "target": 0,
    },
  ];

  final List<int> quickAmounts = [5000, 10000, 20000, 50000, 100000, 200000];

  final List<Map<String, dynamic>> riwayatInfaq = [
    {
      "program": "Infaq Masjid",
      "nominal": 50000,
      "tanggal": "26 Jan 2024",
      "metode": "SALDO",
    },
    {
      "program": "Infaq Pendidikan",
      "nominal": 100000,
      "tanggal": "15 Jan 2024",
      "metode": "QRIS",
    },
    {
      "program": "Infaq Bebas",
      "nominal": 20000,
      "tanggal": "30 Des 2023",
      "metode": "SALDO",
    },
    {
      "program": "Infaq Sosial",
      "nominal": 75000,
      "tanggal": "20 Des 2023",
      "metode": "BRI",
    },
  ];

  int get totalInfaqBulanIni => 50000 + 100000;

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

  void _setQuickAmount(int amount) {
    setState(() {
      nominalValue = amount;
      nominalCtrl.text = _formatInput(amount.toString());
      nominalCtrl.selection =
          TextSelection.collapsed(offset: nominalCtrl.text.length);
    });
  }

  String _formatInput(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';
    final number = int.parse(digits);
    String result = number.toString();
    String formatted = '';
    int count = 0;
    for (int i = result.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) formatted = '.$formatted';
      formatted = result[i] + formatted;
      count++;
    }
    return formatted;
  }

  void _onNominalChanged(String value) {
    final digits = value.replaceAll('.', '');
    setState(() {
      nominalValue = digits.isEmpty ? 0 : (int.tryParse(digits) ?? 0);
    });
  }

  void _konfirmasi() {
    if (nominalValue == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Masukkan nominal infaq terlebih dahulu."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final program = programList[selectedProgram];
    final Color color = program['color'] as Color;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.volunteer_activism, color: color, size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              "Konfirmasi Infaq",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Kartu program
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.07),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(program['icon'] as IconData, color: color, size: 22),
                  const SizedBox(width: 10),
                  Text(
                    program['nama'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _dialogRow("Nominal Infaq", formatRupiah(nominalValue)),
            const SizedBox(height: 8),
            _dialogRow("Metode", metode),
            const Divider(height: 20),
            _dialogRow(
              "Total Dibayar",
              formatRupiah(nominalValue),
              valueColor: color,
              bold: true,
            ),
            const SizedBox(height: 10),
            Text(
              "\"Infaq yang kamu keluarkan adalah tabungan kebaikan yang tidak akan pernah habis.\"",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade500,
              ),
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
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 0,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      "Infaq ${formatRupiah(nominalValue)} berhasil. Jazakallah khair!"),
                  backgroundColor: color,
                ),
              );
              nominalCtrl.clear();
              setState(() => nominalValue = 0);
            },
            child:
                const Text("Konfirmasi", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _dialogRow(String label, String value,
      {Color? valueColor, bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: bold ? FontWeight.bold : FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 16,
            decoration: BoxDecoration(
              color: const Color(0xFFE91E63),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _metodeCard(String value, String label, IconData icon, Color color) {
    final bool active = metode == value;
    return GestureDetector(
      onTap: () => setState(() => metode = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: active ? color.withOpacity(0.06) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? color : Colors.grey.shade200,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade100, blurRadius: 4),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: active ? color.withOpacity(0.15) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: active ? color : Colors.grey, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active ? color : Colors.black87,
                ),
              ),
            ),
            Icon(
              active ? Icons.check_circle : Icons.radio_button_unchecked,
              color: active ? color : Colors.grey.shade400,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final program = programList[selectedProgram];
    final Color activeColor = program['color'] as Color;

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
                  colors: [Color(0xFFC2185B), Color(0xFFE91E63)],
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
                          onTap: () => Navigator.pop(context),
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
                          "Infaq",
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

                  // Kartu info infaq bulan ini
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
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.volunteer_activism,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Total Infaqmu Bulan Ini",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 11),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                formatRupiah(totalInfaqBulanIni),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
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
                              "Transaksi",
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 10),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${riwayatInfaq.length}x",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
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

            // ── FORM ─────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // PILIH PROGRAM
                  _sectionLabel("Pilih Program Infaq"),
                  ...programList.map((prog) {
                    final bool active = selectedProgram == prog['id'];
                    final Color col = prog['color'] as Color;
                    final int terkumpul = prog['terkumpul'] as int;
                    final int target = prog['target'] as int;
                    final double progress =
                        target > 0 ? (terkumpul / target).clamp(0.0, 1.0) : 1.0;

                    return GestureDetector(
                      onTap: () => setState(() => selectedProgram = prog['id']),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: active ? col.withOpacity(0.06) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: active ? col : Colors.grey.shade200,
                            width: active ? 1.8 : 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.grey.shade200, blurRadius: 6),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: col.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(prog['icon'] as IconData,
                                      color: col, size: 22),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        prog['nama'],
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: active
                                              ? col
                                              : const Color(0xFF1A1A2E),
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        prog['deskripsi'],
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey.shade500),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  active
                                      ? Icons.check_circle
                                      : Icons.radio_button_unchecked,
                                  color: active ? col : Colors.grey.shade300,
                                  size: 22,
                                ),
                              ],
                            ),
                            if (target > 0) ...[
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Terkumpul: ${formatRupiah(terkumpul)}",
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey.shade500),
                                  ),
                                  Text(
                                    "Target: ${formatRupiah(target)}",
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey.shade500),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 6,
                                  backgroundColor: col.withOpacity(0.15),
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(col),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }).toList(),

                  const SizedBox(height: 20),

                  // NOMINAL
                  _sectionLabel("Nominal Infaq"),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border:
                          Border.all(color: Colors.grey.shade200, width: 1.2),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 16),
                          decoration: BoxDecoration(
                            color: activeColor.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(14),
                              bottomLeft: Radius.circular(14),
                            ),
                          ),
                          child: Text(
                            "Rp",
                            style: TextStyle(
                              color: activeColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: nominalCtrl,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              _ThousandsSeparatorFormatter(),
                            ],
                            onChanged: _onNominalChanged,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                            decoration: const InputDecoration(
                              hintText: "0",
                              hintStyle:
                                  TextStyle(color: Colors.grey, fontSize: 16),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 16),
                            ),
                          ),
                        ),
                        if (nominalValue > 0)
                          GestureDetector(
                            onTap: () {
                              nominalCtrl.clear();
                              setState(() => nominalValue = 0);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Icon(Icons.close,
                                  color: Colors.grey.shade400, size: 18),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // QUICK AMOUNTS
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: quickAmounts.map((amount) {
                      final bool selected = nominalValue == amount;
                      return GestureDetector(
                        onTap: () => _setQuickAmount(amount),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: selected ? activeColor : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                                  selected ? activeColor : Colors.grey.shade300,
                            ),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: activeColor.withOpacity(0.3),
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    )
                                  ]
                                : [],
                          ),
                          child: Text(
                            formatRupiah(amount),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: selected ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // METODE PEMBAYARAN
                  _sectionLabel("Metode Pembayaran"),
                  _metodeCard("SALDO", "Saldo Aktif",
                      Icons.account_balance_wallet_outlined, activeColor),
                  _metodeCard("BRI", "Bank BRI", Icons.account_balance,
                      const Color(0xFF1565C0)),
                  _metodeCard("QRIS", "QRIS", Icons.qr_code_scanner,
                      const Color(0xFF43A047)),

                  const SizedBox(height: 24),

                  // RINGKASAN
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 8),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Ringkasan",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        _dialogRow("Program Infaq", program['nama']),
                        const SizedBox(height: 8),
                        _dialogRow(
                          "Nominal",
                          formatRupiah(nominalValue),
                          valueColor:
                              nominalValue > 0 ? activeColor : Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        _dialogRow("Metode", metode),
                        const Divider(height: 20),
                        _dialogRow(
                          "Total Infaq",
                          formatRupiah(nominalValue),
                          valueColor:
                              nominalValue > 0 ? activeColor : Colors.grey,
                          bold: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // RIWAYAT INFAQ
                  _sectionLabel("Riwayat Infaq Terakhir"),
                  ...riwayatInfaq.map((item) {
                    final Color col = programList.firstWhere(
                        (p) => p['nama'] == item['program'],
                        orElse: () => programList.last)['color'] as Color;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: col.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.volunteer_activism_outlined,
                                color: col, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['program'],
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
                                      item['tanggal'],
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey.shade500),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        item['metode'],
                                        style: TextStyle(
                                            fontSize: 9,
                                            color: Colors.grey.shade600),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Text(
                            "- ${formatRupiah(item['nominal'])}",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: col,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  const SizedBox(height: 16),
                ],
              ),
            ),

            // ── TOMBOL INFAQ ─────────────────────────────────────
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
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        nominalValue > 0 ? activeColor : Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: nominalValue > 0 ? _konfirmasi : null,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.volunteer_activism,
                          color: Colors.white, size: 20),
                      const SizedBox(width: 10),
                      Text(
                        nominalValue > 0
                            ? "Infaq ${formatRupiah(nominalValue)}"
                            : "Masukkan Nominal",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: nominalValue > 0
                              ? Colors.white
                              : Colors.grey.shade500,
                        ),
                      ),
                    ],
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

// ── Formatter ribuan ───────────────────────────────────────────────
class _ThousandsSeparatorFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll('.', '');
    if (digits.isEmpty) return newValue.copyWith(text: '');
    final number = int.tryParse(digits) ?? 0;
    String result = number.toString();
    String formatted = '';
    int count = 0;
    for (int i = result.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) formatted = '.$formatted';
      formatted = result[i] + formatted;
      count++;
    }
    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
