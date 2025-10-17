import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EditPegawaiScreen extends StatefulWidget {
  final Map pegawai;
  final VoidCallback onUpdate;
  const EditPegawaiScreen({
    super.key,
    required this.pegawai,
    required this.onUpdate,
  });

  @override
  State<EditPegawaiScreen> createState() => _EditPegawaiScreenState();
}

class _EditPegawaiScreenState extends State<EditPegawaiScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nama;
  late TextEditingController _jabatan;
  late TextEditingController _telepon;
  late TextEditingController _alamat;

  @override
  void initState() {
    super.initState();
    _nama = TextEditingController(text: widget.pegawai["nama"]);
    _jabatan = TextEditingController(text: widget.pegawai["jabatan"]);
    _telepon = TextEditingController(text: widget.pegawai["telepon"]);
    _alamat = TextEditingController(text: widget.pegawai["alamat"]);
  }

  void _updatePegawai() async {
    if (_formKey.currentState!.validate()) {
      final success = await ApiService.editPegawai(
        id: widget.pegawai["id"].toString(),
        nama: _nama.text,
        jabatan: _jabatan.text,
        telepon: _telepon.text,
        alamat: _alamat.text,
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pegawai berhasil diperbarui")),
        );
        widget.onUpdate();
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal memperbarui pegawai")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Pegawai")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nama,
                decoration: const InputDecoration(labelText: "Nama"),
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: _jabatan,
                decoration: const InputDecoration(labelText: "Jabatan"),
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: _telepon,
                decoration: const InputDecoration(labelText: "Telepon"),
                keyboardType: TextInputType.phone,
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: _alamat,
                decoration: const InputDecoration(labelText: "Alamat"),
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updatePegawai,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text("Simpan Perubahan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
