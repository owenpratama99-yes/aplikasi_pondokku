import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TopupPage extends StatefulWidget {
  const TopupPage({super.key});

  @override
  State<TopupPage> createState() => _TopupPageState();
}

class _TopupPageState extends State<TopupPage> {
  String metode = "BRI";
  int nominalValue = 0;
  final TextEditingController nominalController = TextEditingController();

  final int saldoSaat = 50000;

  final List<int> quickAmounts = [
    10000,
    20000,
    50000,
    100000,
    200000,
    500000,
  ];

  final List<Map<String, dynamic>> metodeList = [
    {
      "value": "BRI",
      "label": "Bank BRI",
      "subtitle": "Transfer via ATM / Mobile Banking",
      "icon": Icons.account_balance,
      "color": Color(0xFF1565C0),
      "admin": 2500,
    },
    {
      "value": "QRIS",
      "label": "QRIS",
      "subtitle": "Scan QR dari aplikasi apapun",
      "icon": Icons.qr_code_scanner,
      "color": Color(0xFF43A047),
      "admin": 0,
    },
    {
      "value": "SALDO",
      "label": "Virtual Account",
      "subtitle": "Bayar lewat VA pondok",
      "icon": Icons.account_balance_wallet_outlined,
      "color": Color(0xFF6A1B9A),
      "admin": 0,
    },
  ];

  int get adminFee {
    final m = metodeList.firstWhere((e) => e["value"] == metode,
        orElse: () => {"admin": 0});
    return m["admin"] as int;
  }

  int get totalBayar => nominalValue + adminFee;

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
      nominalController.text = _formatInput(amount.toString());
      nominalController.selection =
          TextSelection.collapsed(offset: nominalController.text.length);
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
          content: Text("Masukkan nominal top up terlebih dahulu."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (nominalValue < 10000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Minimal top up adalah Rp. 10.000."),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.account_balance_wallet, color: Color(0xFF43A047)),
            SizedBox(width: 8),
            Text(
              "Konfirmasi Top Up",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _dialogRow("Nominal Top Up", formatRupiah(nominalValue)),
            const SizedBox(height: 8),
            _dialogRow("Biaya Admin", formatRupiah(adminFee)),
            const SizedBox(height: 8),
            _dialogRow("Metode", metode),
            const Divider(height: 20),
            _dialogRow("Total Bayar", formatRupiah(totalBayar),
                valueColor: const Color(0xFF43A047), bold: true),
            const SizedBox(height: 8),
            _dialogRow(
              "Saldo Setelah Top Up",
              formatRupiah(saldoSaat + nominalValue),
              valueColor: const Color(0xFF1565C0),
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
              backgroundColor: const Color(0xFF43A047),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      "Top up ${formatRupiah(nominalValue)} berhasil diproses!"),
                  backgroundColor: const Color(0xFF43A047),
                ),
              );
              nominalController.clear();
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
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A1A2E),
        ),
      ),
    );
  }

  Widget _metodeCard(Map<String, dynamic> item) {
    final bool active = metode == item["value"];
    final Color color = item["color"] as Color;

    return GestureDetector(
      onTap: () => setState(() => metode = item["value"]),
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
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: active ? color.withOpacity(0.15) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                item["icon"] as IconData,
                color: active ? color : Colors.grey,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["label"],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: active ? color : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item["subtitle"],
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            if ((item["admin"] as int) == 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Gratis",
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFF43A047),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            else
              Text(
                "+ ${formatRupiah(item["admin"] as int)}",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),
            const SizedBox(width: 8),
            Icon(
              active ? Icons.check_circle : Icons.radio_button_unchecked,
              color: active ? color : Colors.grey.shade300,
              size: 20,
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
      body: SafeArea(
        child: Column(
          children: [
            // ── HEADER GRADIENT ─────────────────────────────────
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF43A047), Color(0xFF5DBB63)],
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
                          "Top Up Saldo",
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

                  // Kartu saldo glassmorphism
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(18),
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
                            Icons.account_balance_wallet_outlined,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Saldo Anda Saat Ini",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                formatRupiah(saldoSaat),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (nominalValue > 0)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                "Setelah Top Up",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 10),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                formatRupiah(saldoSaat + nominalValue),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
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

            // ── FORM ────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // INPUT NOMINAL
                  _sectionLabel("Nominal Top Up"),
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
                          decoration: const BoxDecoration(
                            color: Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14),
                              bottomLeft: Radius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Rp",
                            style: TextStyle(
                              color: Color(0xFF43A047),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: nominalController,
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
                              nominalController.clear();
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

                  // QUICK AMOUNT CHIPS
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
                            color: selected
                                ? const Color(0xFF43A047)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFF43A047)
                                  : Colors.grey.shade300,
                            ),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: const Color(0xFF43A047)
                                          .withOpacity(0.3),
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
                  ...metodeList.map((item) => _metodeCard(item)).toList(),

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
                        const SizedBox(height: 14),
                        _dialogRow(
                          "Nominal Top Up",
                          formatRupiah(nominalValue),
                          valueColor: nominalValue > 0
                              ? const Color(0xFF43A047)
                              : Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        _dialogRow(
                          "Biaya Admin",
                          adminFee == 0 ? "Gratis" : formatRupiah(adminFee),
                          valueColor: adminFee == 0
                              ? const Color(0xFF43A047)
                              : Colors.black87,
                        ),
                        const Divider(height: 20),
                        _dialogRow(
                          "Total Bayar",
                          formatRupiah(totalBayar),
                          valueColor: nominalValue > 0
                              ? const Color(0xFF1A1A2E)
                              : Colors.grey,
                          bold: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),

            // ── TOMBOL TOP UP ────────────────────────────────────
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
                    backgroundColor: const Color(0xFF43A047),
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: nominalValue >= 10000 ? _konfirmasi : null,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.account_balance_wallet_outlined,
                          color: Colors.white, size: 20),
                      const SizedBox(width: 10),
                      Text(
                        nominalValue >= 10000
                            ? "Top Up ${formatRupiah(nominalValue)}"
                            : nominalValue > 0
                                ? "Minimal Rp. 10.000"
                                : "Masukkan Nominal",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: nominalValue >= 10000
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
