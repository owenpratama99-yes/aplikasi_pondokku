import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/home_page.dart';
import 'package:aplikasi_pondok/pages/edit_profile_page.dart';
import 'package:aplikasi_pondok/pages/daftar_tagihan_page.dart';
import 'package:aplikasi_pondok/screen/login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool notifikasiAktif = true;

  // ── Data Profil (state) ───────────────────────────────────────
  String _nama = "Agus Dika";
  String _nis = "20240042";
  String _kelas = "3A - AGAMA";
  String _kamar = "Kamar 7 - Gedung Al-Rahman";
  String _tahunMasuk = "2023";
  String _namaPondok = "Pondok Pesantren Al-Hikmah";
  String _noHP = "0812-3456-7890";
  String _email = "agusdika@email.com";
  String _namaAyah = "Bapak Suprihatin";
  String _namaIbu = "Ibu Puji";
  String _noHPWali = "0898-7654-3210";
  String _alamat = "Dongko, Trenggalek, Jawa Timur";

  // Inisial avatar dari nama
  String get _initials {
    final parts = _nama.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  // Navigasi ke halaman edit profil
  Future<void> _bukaEditProfil() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfilePage(
          profileData: {
            'nama': _nama,
            'nis': _nis,
            'kelas': _kelas,
            'kamar': _kamar,
            'tahunMasuk': _tahunMasuk,
            'namaPondok': _namaPondok,
            'noHP': _noHP,
            'email': _email,
            'namaWali': _namaAyah + " & " + _namaIbu,
            'noHPWali': _noHPWali,
            'alamat': _alamat,
          },
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _nama = result['nama'] ?? _nama;
        _noHP = result['noHP'] ?? _noHP;
        _email = result['email'] ?? _email;
        _namaAyah = result['namaAyah'] ?? _namaAyah;
        _namaIbu = result['namaIbu'] ?? _namaIbu;
        _noHPWali = result['noHPWali'] ?? _noHPWali;
        _alamat = result['alamat'] ?? _alamat;
      });
    }
  }

  // ── Dialog Ubah Password ──────────────────────────────────────
  void _showUbahPasswordDialog() {
    final oldPassCtrl = TextEditingController();
    final newPassCtrl = TextEditingController();
    final confirmPassCtrl = TextEditingController();
    bool showOld = false;
    bool showNew = false;
    bool showConfirm = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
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
                            color: const Color(0xFF43A047).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.lock_outline,
                              color: Color(0xFF43A047), size: 20),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Ubah Password",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Input password lama
                    _passField(
                      ctrl: oldPassCtrl,
                      label: "Password Lama",
                      show: showOld,
                      onToggle: () => setSheetState(() => showOld = !showOld),
                    ),
                    const SizedBox(height: 12),

                    // Input password baru
                    _passField(
                      ctrl: newPassCtrl,
                      label: "Password Baru",
                      show: showNew,
                      onToggle: () => setSheetState(() => showNew = !showNew),
                    ),
                    const SizedBox(height: 12),

                    // Konfirmasi password baru
                    _passField(
                      ctrl: confirmPassCtrl,
                      label: "Konfirmasi Password Baru",
                      show: showConfirm,
                      onToggle: () =>
                          setSheetState(() => showConfirm = !showConfirm),
                    ),
                    const SizedBox(height: 20),

                    // Tombol simpan
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A047),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          if (newPassCtrl.text != confirmPassCtrl.text) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text("Konfirmasi password tidak cocok."),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Password berhasil diubah!"),
                              backgroundColor: Color(0xFF43A047),
                            ),
                          );
                        },
                        child: const Text(
                          "Simpan Password",
                          style: TextStyle(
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
      },
    );
  }

  Widget _passField({
    required TextEditingController ctrl,
    required String label,
    required bool show,
    required VoidCallback onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1.2),
      ),
      child: TextField(
        controller: ctrl,
        obscureText: !show,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 13, color: Colors.grey.shade500),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          suffixIcon: GestureDetector(
            onTap: onToggle,
            child: Icon(
              show ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              color: Colors.grey.shade400,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

  // ── Dialog Logout ─────────────────────────────────────────────
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.logout_outlined,
                  color: Colors.red, size: 20),
            ),
            const SizedBox(width: 12),
            const Text(
              "Keluar",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const Text(
          "Apakah kamu yakin ingin keluar dari akun ini?",
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 0,
            ),
            onPressed: () {
              Navigator.pop(context);

            // Pindah ke LoginPage & hapus semua halaman sebelumnya
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
            );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Berhasil keluar dari akun."),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text("Keluar", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ── Info Row ──────────────────────────────────────────────────
  Widget _infoRow(IconData icon, String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Menu Item ─────────────────────────────────────────────────
  Widget _menuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required Color color,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    ),
                  ],
                ],
              ),
            ),
            trailing ??
                Icon(Icons.chevron_right,
                    color: Colors.grey.shade400, size: 20),
          ],
        ),
      ),
    );
  }

  // ── Section Label ─────────────────────────────────────────────
  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A1A2E),
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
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
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DaftarTagihanPage()),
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
            // ── HEADER GRADIENT ──────────────────────────────────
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
                          "Profil Saya",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: _bukaEditProfil,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.edit_outlined,
                                color: Colors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Avatar + nama + NIS
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 24),
                    child: Column(
                      children: [
                        // Avatar
                        Stack(
                          children: [
                            Container(
                              width: 86,
                              height: 86,
                              decoration: BoxDecoration(
                                color: const Color(0xFF2E7D32),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.6),
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  _initials,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 28,
                                  ),
                                ),
                              ),
                            ),
                            // Badge aktif
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Colors.greenAccent.shade400,
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Nama
                        Text(
                          _nama,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),

                        // NIS
                        Text(
                          "NIS: $_nis",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Badge info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _headerBadge(
                                Icons.school_outlined, _kelas.split(' ').first),
                            const SizedBox(width: 8),
                            _headerBadge(Icons.bed_outlined,
                                _kamar.split(' ').take(2).join(' ')),
                            const SizedBox(width: 8),
                            _headerBadge(Icons.check_circle_outline, "Aktif",
                                color: Colors.greenAccent.shade400),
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
                  // DATA SANTRI
                  _sectionLabel("Data Santri"),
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
                      children: [
                        _infoRow(Icons.badge_outlined, "NIS", _nis,
                            const Color(0xFF43A047)),
                        _infoRow(Icons.school_outlined, "Kelas", _kelas,
                            const Color(0xFF1565C0)),
                        _infoRow(Icons.bed_outlined, "Kamar", _kamar,
                            const Color(0xFF6A1B9A)),
                        _infoRow(Icons.calendar_today_outlined, "Tahun Masuk",
                            _tahunMasuk, const Color(0xFFFF6F00)),
                        _infoRow(Icons.mosque_outlined, "Nama Pondok",
                            _namaPondok, const Color(0xFF43A047)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // KONTAK
                  _sectionLabel("Kontak & Informasi"),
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
                      children: [
                        _infoRow(Icons.phone_outlined, "No. HP Santri", _noHP,
                            const Color(0xFF43A047)),
                        _infoRow(Icons.email_outlined, "Email", _email,
                            const Color(0xFF1565C0)),
                        _infoRow(Icons.person_outline, "Nama Ayah", _namaAyah,
                            const Color(0xFF6A1B9A)),
                        _infoRow(Icons.person_outline, "Nama Ibu", _namaIbu,
                            const Color(0xFF6A1B9A)),
                        _infoRow(Icons.phone_in_talk_outlined, "No. HP Orang Tua", 
                        _noHPWali, const Color(0xFFE53935)),
                        _infoRow(Icons.location_on_outlined, "Alamat", _alamat,
                            const Color(0xFFFF6F00)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PENGATURAN
                  _sectionLabel("Pengaturan"),
                  _menuItem(
                    icon: Icons.lock_outline,
                    title: "Ubah Password",
                    subtitle: "Perbarui kata sandi akun kamu",
                    color: const Color(0xFF1565C0),
                    onTap: _showUbahPasswordDialog,
                  ),
                  _menuItem(
                    icon: Icons.notifications_outlined,
                    title: "Notifikasi",
                    subtitle: notifikasiAktif ? "Aktif" : "Nonaktif",
                    color: const Color(0xFFFF6F00),
                    trailing: Switch(
                      value: notifikasiAktif,
                      activeColor: const Color(0xFF43A047),
                      onChanged: (val) => setState(() => notifikasiAktif = val),
                    ),
                    onTap: () =>
                        setState(() => notifikasiAktif = !notifikasiAktif),
                  ),

                  const SizedBox(height: 6),

                  _menuItem(
                    icon: Icons.chat_bubble_outline,
                    title: "Hubungi Kami",
                    subtitle: "Kirim pesan ke admin pondok",
                    color: const Color(0xFF43A047),
                    onTap: () {},
                  ),
                  _menuItem(
                    icon: Icons.info_outline,
                    title: "Tentang Aplikasi",
                    subtitle: "Versi 1.0.0",
                    color: Colors.grey,
                    onTap: () {},
                  ),

                  const SizedBox(height: 6),

                  // KELUAR
                  _menuItem(
                    icon: Icons.logout_outlined,
                    title: "Keluar",
                    subtitle: "Logout dari akun ini",
                    color: Colors.red,
                    trailing: const Icon(Icons.chevron_right,
                        color: Colors.red, size: 20),
                    onTap: _showLogoutDialog,
                  ),
                  

                  const SizedBox(height: 12),

                  // Footer app version
                  Center(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF43A047).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.mosque,
                              color: Color(0xFF43A047), size: 28),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "PONDOKKU",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF43A047),
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Versi 1.0.0 • © 2024 Pondokku",
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade400),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerBadge(IconData icon, String label, {Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border:
            Border.all(color: color ?? Colors.white.withOpacity(0.4), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color ?? Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color ?? Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
