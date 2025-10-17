import 'package:apppegawai_flutter_microservices/screens/add_pegawai_screen.dart';
import 'package:apppegawai_flutter_microservices/screens/edit_pegawai_screen.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ListPegawaiScreen extends StatefulWidget {
  const ListPegawaiScreen({super.key});

  @override
  State<ListPegawaiScreen> createState() => _ListPegawaiScreenState();
}

class _ListPegawaiScreenState extends State<ListPegawaiScreen> {
  late Future<List<dynamic>> futurePegawai;

  @override
  void initState() {
    super.initState();
    futurePegawai = ApiService.getPegawai();
  }

  Future<void> _refreshData() async {
    setState(() {
      futurePegawai = ApiService.getPegawai();
    });
  }

  void _deletePegawai(String id) async {
    final success = await ApiService.deletePegawai(id);
    if (success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Pegawai berhasil dihapus")));
      _refreshData();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Gagal menghapus pegawai")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Pegawai"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: FutureBuilder<List<dynamic>>(
          future: futurePegawai,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Belum ada data pegawai"));
            }

            final pegawaiList = snapshot.data!;
            return ListView.builder(
              itemCount: pegawaiList.length,
              itemBuilder: (context, index) {
                final pegawai = pegawaiList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Text(
                        pegawai["nama"][0].toUpperCase(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(pegawai["nama"]),
                    subtitle: Text(
                      "Jabatan: ${pegawai["jabatan"]}\nTelepon: ${pegawai["telepon"]}",
                    ),
                    isThreeLine: true,
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == "edit") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => EditPegawaiScreen(
                                    pegawai: pegawai,
                                    onUpdate: _refreshData,
                                  ),
                            ),
                          );
                        } else if (value == "delete") {
                          _deletePegawai(pegawai["id"].toString());
                        }
                      },
                      itemBuilder:
                          (context) => [
                            const PopupMenuItem(
                              value: "edit",
                              child: Text("Edit"),
                            ),
                            const PopupMenuItem(
                              value: "delete",
                              child: Text("Hapus"),
                            ),
                          ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddPegawaiScreen(onAdd: _refreshData),
            ),
          );
        },
      ),
    );
  }
}
