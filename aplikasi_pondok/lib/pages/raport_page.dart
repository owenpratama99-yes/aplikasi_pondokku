import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/student_detail_page.dart';

class RaportPage extends StatefulWidget {
  const RaportPage({Key? key}) : super(key: key);

  @override
  State<RaportPage> createState() => _RaportPageState();
}

class _RaportPageState extends State<RaportPage> {

  // 🔥 STATE TAHUN
  int selectedYear = 1;
int selectedSemester = 0;

final List<String> tahunList = ["2022", "2023", "2024"];
final List<String> semesterList = ["Semester 1", "Semester 2"];

final Map<String, Map<String, Map<String, int>>> nilaiData = {
  "2023": {
    "Semester 1": {
      "Matematika": 80,
      "Bahasa Inggris": 75,
      "IPA": 85,
    },
    "Semester 2": {
      "Matematika": 85,
      "Bahasa Inggris": 78,
      "IPA": 92,
      "Sejarah": 88,
    },
  },
  "2024": {
    "Semester 1": {
      "Matematika": 88,
      "Bahasa Inggris": 80,
      "IPA": 90,
    },
    "Semester 2": {
      "Matematika": 90,
      "Bahasa Inggris": 82,
      "IPA": 95,
    },
  },
};

Map<String, int> get nilai {
  final tahun = tahunList[selectedYear];
  final semester = semesterList[selectedSemester];
  return nilaiData[tahun]?[semester] ?? {};
}

double get rataRata =>
    nilai.isEmpty ? 0 : nilai.values.reduce((a, b) => a + b) / nilai.length;

  Color _getColor(int nilai) {
    if (nilai >= 90) return Colors.green;
    if (nilai >= 80) return Colors.lightGreen;
    if (nilai >= 70) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: Column(
          children: [

            // 🔥 HEADER
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                ),
              ),
              child: Column(
                children: [

                  // TITLE
                  Padding(
                    padding: const EdgeInsets.all(16),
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
                          "Raport",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 📊 CARD RATA-RATA
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Rata-rata Nilai",
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          rataRata.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          tahunList[selectedYear],
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: rataRata / 100,
                          backgroundColor:
                              Colors.white.withOpacity(0.3),
                          valueColor:
                              const AlwaysStoppedAnimation(Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 🔽 BODY
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [

                  // 👤 INFO SISWA
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.shade50,
                          Colors.white,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF4CAF50),
                                Color(0xFF2E7D32)
                              ],
                            ),
                          ),
                          child: const CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person,
                                color: Color(0xFF4CAF50), size: 30),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Agus Dika",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _chip("Kelas 3A"),
                                  const SizedBox(width: 8),
                                  _chip(tahunList[selectedYear]),
                                ],
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const StudentDetailPage(),
                              ),
                            );
                          },
                          child: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🎯 PILIH SEMESTER
Container(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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

      // ⬅️ LEFT BUTTON
      GestureDetector(
        onTap: selectedSemester > 0
            ? () => setState(() {
                  selectedSemester--;
                })
            : null,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: selectedSemester > 0
                ? Colors.green.withOpacity(0.1)
                : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.chevron_left,
            color: selectedSemester > 0
                ? Colors.green
                : Colors.grey.shade400,
            size: 20,
          ),
        ),
      ),

      // 📅 TEXT SEMESTER + TAHUN
      Row(
        children: [
          const Icon(
            Icons.calendar_month_outlined,
            size: 16,
            color: Colors.green,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                semesterList[selectedSemester],
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),
        ],
      ),

      // ➡️ RIGHT BUTTON
      GestureDetector(
        onTap: selectedSemester < semesterList.length - 1
            ? () => setState(() {
                  selectedSemester++;
                })
            : null,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: selectedSemester < semesterList.length - 1
                ? Colors.green.withOpacity(0.1)
                : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.chevron_right,
            color: selectedSemester < semesterList.length - 1
                ? Colors.green
                : Colors.grey.shade400,
            size: 20,
          ),
        ),
      ),
    ],
  ),
),

const SizedBox(height: 14),

                  // 📊 NILAI
                  const Text(
                    "Daftar Nilai",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  ...nilai.entries.map((e) {
                    final color = _getColor(e.value);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 6),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(width: 4, color: color),
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.all(14),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,
                                    children: [
                                      Text(e.key),
                                      Text("${e.value}",
                                          style: TextStyle(
                                              color: color,
                                              fontWeight:
                                                  FontWeight.bold)),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  LinearProgressIndicator(
                                    value: e.value / 100,
                                    color: color,
                                    backgroundColor:
                                        Colors.grey[300],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  const SizedBox(height: 20),

                  // ⬇️ BUTTON
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download),
                    label: const Text("Download Raport"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF4CAF50),
                      padding: const EdgeInsets.symmetric(
                          vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(14),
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

  Widget _chip(String text) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.green,
        ),
      ),
    );
  }
}