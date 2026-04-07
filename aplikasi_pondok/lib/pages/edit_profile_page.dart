import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final Map<String, String> profileData;
  const EditProfilePage({super.key, required this.profileData});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _namaCtrl;
  late TextEditingController _noHPCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _namaWaliCtrl;
  late TextEditingController _noHPWaliCtrl;
  late TextEditingController _alamatCtrl;

  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController(text: widget.profileData['nama']);
    _noHPCtrl = TextEditingController(text: widget.profileData['noHP']);
    _emailCtrl = TextEditingController(text: widget.profileData['email']);
    _namaWaliCtrl = TextEditingController(text: widget.profileData['namaWali']);
    _noHPWaliCtrl = TextEditingController(text: widget.profileData['noHPWali']);
    _alamatCtrl = TextEditingController(text: widget.profileData['alamat']);

    for (final ctrl in [
      _namaCtrl,
      _noHPCtrl,
      _emailCtrl,
      _namaWaliCtrl,
      _noHPWaliCtrl,
      _alamatCtrl
    ]) {
      ctrl.addListener(() => setState(() => _hasChanges = true));
    }
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _noHPCtrl.dispose();
    _emailCtrl.dispose();
    _namaWaliCtrl.dispose();
    _noHPWaliCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  // ── Simpan perubahan ─────────────────────────────────────────
  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final updated = {
      'nama': _namaCtrl.text.trim(),
      'noHP': _noHPCtrl.text.trim(),
      'email': _emailCtrl.text.trim(),
      'namaWali': _namaWaliCtrl.text.trim(),
      'noHPWali': _noHPWaliCtrl.text.trim(),
      'alamat': _alamatCtrl.text.trim(),
      // read-only — bawa kembali apa adanya
      'nis': widget.profileData['nis'] ?? '',
      'kelas': widget.profileData['kelas'] ?? '',
      'kamar': widget.profileData['kamar'] ?? '',
      'tahunMasuk': widget.profileData['tahunMasuk'] ?? '',
      'namaPondok': widget.profileData['namaPondok'] ?? '',
    };

    Navigator.pop(context, updated);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil berhasil diperbarui!'),
        backgroundColor: Color(0xFF43A047),
      ),
    );
  }

  // ── Konfirmasi keluar jika ada perubahan ─────────────────────
  Future<bool> _onWillPop() async {
    if (!_hasChanges) return true;
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Batalkan Perubahan?',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: const Text(
          'Perubahan yang kamu buat belum disimpan. Yakin ingin keluar?',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child:
                const Text('Lanjut Edit', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 0,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Keluar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // ── Widget helper: field editable ────────────────────────────
  Widget _editField({
    required TextEditingController ctrl,
    required String label,
    required IconData icon,
    required Color color,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200, width: 1.2),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade100, blurRadius: 4),
        ],
      ),
      child: TextFormField(
        controller: ctrl,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E)),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 13, color: Colors.grey.shade500),
          prefixIcon: Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
        ),
      ),
    );
  }

  // ── Widget helper: field read-only ───────────────────────────
  Widget _readOnlyField({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200, width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color.withOpacity(0.5), size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.lock_outline, size: 14, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // ── Section label ────────────────────────────────────────────
  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 4),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 16,
            decoration: BoxDecoration(
              color: const Color(0xFF43A047),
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

  @override
  Widget build(BuildContext context) {
    final initials = _namaCtrl.text.isNotEmpty
        ? _namaCtrl.text.trim().split(' ').map((e) => e[0]).take(2).join()
        : 'DK';

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6F9),
        body: SafeArea(
          child: Column(
            children: [
              // ── HEADER ──────────────────────────────────────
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
                    // Back + Judul + Simpan
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              if (await _onWillPop()) Navigator.pop(context);
                            },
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
                            "Edit Profil",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const Spacer(),
                          // Tombol Simpan di header
                          GestureDetector(
                            onTap: _simpan,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: _hasChanges
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "Simpan",
                                style: TextStyle(
                                  color: _hasChanges
                                      ? const Color(0xFF43A047)
                                      : Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Avatar edit
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 20, 0, 24),
                      child: Column(
                        children: [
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
                                    initials.toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 28,
                                    ),
                                  ),
                                ),
                              ),
                              // Tombol kamera
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Fitur ganti foto segera hadir.'),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: const Color(0xFF43A047),
                                          width: 1.5),
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt_outlined,
                                      size: 14,
                                      color: Color(0xFF43A047),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Ketuk ikon kamera untuk ganti foto",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── FORM ────────────────────────────────────────
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Informasi Pribadi
                      _sectionLabel("Informasi Pribadi"),
                      _editField(
                        ctrl: _namaCtrl,
                        label: "Nama Lengkap",
                        icon: Icons.person_outline,
                        color: const Color(0xFF43A047),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Nama tidak boleh kosong'
                            : null,
                      ),
                      _readOnlyField(
                        label: "NIS",
                        value: widget.profileData['nis'] ?? '-',
                        icon: Icons.badge_outlined,
                        color: const Color(0xFF43A047),
                      ),
                      _readOnlyField(
                        label: "Kelas",
                        value: widget.profileData['kelas'] ?? '-',
                        icon: Icons.school_outlined,
                        color: const Color(0xFF1565C0),
                      ),
                      _readOnlyField(
                        label: "Kamar",
                        value: widget.profileData['kamar'] ?? '-',
                        icon: Icons.bed_outlined,
                        color: const Color(0xFF6A1B9A),
                      ),
                      _readOnlyField(
                        label: "Tahun Masuk",
                        value: widget.profileData['tahunMasuk'] ?? '-',
                        icon: Icons.calendar_today_outlined,
                        color: const Color(0xFFFF6F00),
                      ),

                      const SizedBox(height: 6),

                      // Kontak
                      _sectionLabel("Kontak"),
                      _editField(
                        ctrl: _noHPCtrl,
                        label: "No. HP Santri",
                        icon: Icons.phone_outlined,
                        color: const Color(0xFF43A047),
                        keyboardType: TextInputType.phone,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'No. HP tidak boleh kosong'
                            : null,
                      ),
                      _editField(
                        ctrl: _emailCtrl,
                        label: "Email",
                        icon: Icons.email_outlined,
                        color: const Color(0xFF1565C0),
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Email tidak boleh kosong';
                          }
                          if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w]{2,}$')
                              .hasMatch(v.trim())) {
                            return 'Format email tidak valid';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 6),

                      // Informasi Wali
                      _sectionLabel("Informasi Wali"),
                      _editField(
                        ctrl: _namaWaliCtrl,
                        label: "Nama Wali",
                        icon: Icons.person_outline,
                        color: const Color(0xFF6A1B9A),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Nama wali tidak boleh kosong'
                            : null,
                      ),
                      _editField(
                        ctrl: _noHPWaliCtrl,
                        label: "No. HP Wali",
                        icon: Icons.phone_in_talk_outlined,
                        color: const Color(0xFFE53935),
                        keyboardType: TextInputType.phone,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'No. HP wali tidak boleh kosong'
                            : null,
                      ),
                      _editField(
                        ctrl: _alamatCtrl,
                        label: "Alamat",
                        icon: Icons.location_on_outlined,
                        color: const Color(0xFFFF6F00),
                        maxLines: 3,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Alamat tidak boleh kosong'
                            : null,
                      ),

                      const SizedBox(height: 10),

                      // Tombol Simpan bawah
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _hasChanges
                                ? const Color(0xFF43A047)
                                : Colors.grey.shade300,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          onPressed: _hasChanges ? _simpan : null,
                          icon: const Icon(Icons.save_outlined,
                              color: Colors.white, size: 20),
                          label: const Text(
                            "Simpan Perubahan",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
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
}
