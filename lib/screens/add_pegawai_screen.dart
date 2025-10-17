import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddPegawaiScreen extends StatefulWidget {
  final VoidCallback onAdd;
  const AddPegawaiScreen({super.key, required this.onAdd});

  @override
  State<AddPegawaiScreen> createState() => _AddPegawaiScreenState();
}

class _AddPegawaiScreenState extends State<AddPegawaiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _jabatan = TextEditingController();
  final _telepon = TextEditingController();
  final _alamat = TextEditingController();

  void _simpanPegawai() async {
    if (_formKey.currentState!.validate()) {
      final success = await ApiService.addPegawai(
        nama: _nama.text,
        jabatan: _jabatan.text,
        telepon: _telepon.text,
        alamat: _alamat.text,
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pegawai berhasil ditambahkan")),
        );
        widget.onAdd();
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal menambahkan pegawai")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Pegawai")),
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
                onPressed: _simpanPegawai,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
