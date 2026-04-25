import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ListUserDataPage());
  }
}

class ListUserDataPage extends StatefulWidget {
  const ListUserDataPage({super.key});

  @override
  State<ListUserDataPage> createState() => _ListUserDataPageState();
}

class UserModel {
  int id;
  String nama;
  int umur;

  UserModel(this.id, {required this.nama, required this.umur});
}

class _ListUserDataPageState extends State<ListUserDataPage> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _umurCtrl = TextEditingController();

  List<UserModel> userlist = [
    UserModel(1, nama: "satu", umur: 10),
    UserModel(2, nama: "dua", umur: 20),
    UserModel(3, nama: "tiga", umur: 30),
    UserModel(4, nama: "empat", umur: 40),
  ];

  void _form(int? id) {
    if (id != null) {
      var user = userlist.firstWhere((data) => data.id == id);
      _nameCtrl.text = user.nama;
      _umurCtrl.text = user.umur.toString();
    } else {
      _nameCtrl.clear();
      _umurCtrl.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          // ✅ DIPERBAIKI
          20,
          20,
          20,
          MediaQuery.of(context).viewInsets.bottom + 50,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(hintText: "Nama"),
            ),
            TextField(
              controller: _umurCtrl,
              decoration: InputDecoration(hintText: "Umur"),
              keyboardType: TextInputType.number,
            ),
            ElevatedButton(
              onPressed: () => _save(
                id,
                _nameCtrl.text,
                int.parse(_umurCtrl.text),
              ), // ✅ DIPERBAIKI
              child: Text(id == null ? "tambah" : "perbaharui"),
            ),
          ],
        ),
      ),
    );
  }

  void _save(int? id, String nama, int umur) {
    // ✅ DIPERBAIKI
    if (id != null) {
      var user = userlist.firstWhere((data) => data.id == id);
      setState(() {
        user.nama = nama;
        user.umur = umur;
      });
    } else {
      var nextId = userlist.length + 1;
      var newuser = UserModel(nextId, nama: nama, umur: umur);
      setState(() {
        userlist.add(newuser);
      });
    }

    Navigator.pop(context);
  }

  void _delete(int? id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("konfirmasi hapus"),
        content: Text("apakah anda yakin ingin menghapus data ini?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("batal"),
          ),
          TextButton(
            onPressed: () {
              setState(() => userlist.removeWhere((data) => data.id == id));
              Navigator.pop(context);
            },
            child: Text("hapus"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User List")),
      body: ListView.builder(
        itemCount: userlist.length,
        itemBuilder: (ctx, i) => ListTile(
          title: Text(userlist[i].nama),
          subtitle: Text("umur: ${userlist[i].umur} tahun"),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () => _form(userlist[i].id),
                child: Icon(Icons.edit),
              ),
              TextButton(
                onPressed: () => _delete(userlist[i].id),
                child: Icon(Icons.delete),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _form(null),
        child: Icon(Icons.add),
      ),
    );
  }
}
