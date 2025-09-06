import 'package:flutter/material.dart';

void main() {
  runApp(AplikasiBaru());
}

class AplikasiBaru extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Sederhana',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => StateLoginPage();
}

class StateLoginPage extends State<LoginPage> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  String error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: username, decoration: InputDecoration(labelText: 'Username')),
            TextField(controller: password, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (username.text == 'user' && password.text == '123') {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MenuUtama()));
                } else {
                  setState(() { error = 'Username atau password salah'; });
                }
              },
              child: Text('Login'),
            ),
            if (error.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(error, style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ),
    );
  }
}

class MenuUtama extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menu Utama')),
      body: ListView(
        children: [
          ListTile(title: Text('Data Kelompok'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DataKelompokPage()))),
          ListTile(title: Text('Kalkulator'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => KalkulatorPage()))),
          ListTile(title: Text('Cek Ganjil/Genap'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GanjilGenapPage()))),
          ListTile(title: Text('Jumlah Total Angka'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => JumlahTotalPage()))),
        ],
      ),
    );
  }
}

class DataKelompokPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Kelompok')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kelompok xx:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('1. Barita'),
            Text('2. Bima'),
            Text('3. Rahman'),
          ],
        ),
      ),
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  @override
  State<KalkulatorPage> createState() => StateKalkulatorPage();
}

class StateKalkulatorPage extends State<KalkulatorPage> {
  TextEditingController a = TextEditingController();
  TextEditingController b = TextEditingController();
  String hasil = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kalkulator')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: a, decoration: InputDecoration(labelText: 'Angka 1'), keyboardType: TextInputType.number),
            TextField(controller: b, decoration: InputDecoration(labelText: 'Angka 2'), keyboardType: TextInputType.number),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {
                  double aa = double.tryParse(a.text) ?? 0;
                  double bb = double.tryParse(b.text) ?? 0;
                  setState(() { hasil = 'Hasil: ${aa + bb}'; });
                }, child: Text('+')),
                ElevatedButton(onPressed: () {
                  double aa = double.tryParse(a.text) ?? 0;
                  double bb = double.tryParse(b.text) ?? 0;
                  setState(() { hasil = 'Hasil: ${aa - bb}'; });
                }, child: Text('-')),
                ElevatedButton(onPressed: () {
                  double aa = double.tryParse(a.text) ?? 0;
                  double bb = double.tryParse(b.text) ?? 0;
                  setState(() { hasil = 'Hasil: ${aa * bb}'; });
                }, child: Text('x')),
                ElevatedButton(onPressed: () {
                  double aa = double.tryParse(a.text) ?? 0;
                  double bb = double.tryParse(b.text) ?? 0;
                  setState(() { hasil = bb != 0 ? 'Hasil: ${aa / bb}' : 'Tidak bisa dibagi nol'; });
                }, child: Text('/')),
              ],
            ),
            SizedBox(height: 16),
            Text(hasil),
          ],
        ),
      ),
    );
  }
}

class GanjilGenapPage extends StatefulWidget {
  @override
  State<GanjilGenapPage> createState() => StateGanjilGenapPage();
}

class StateGanjilGenapPage extends State<GanjilGenapPage> {
  TextEditingController angka = TextEditingController();
  String hasil = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cek Ganjil/Genap')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: angka, decoration: InputDecoration(labelText: 'Masukkan angka'), keyboardType: TextInputType.number),
            ElevatedButton(onPressed: () {
              int n = int.tryParse(angka.text) ?? 0;
              setState(() { hasil = n % 2 == 0 ? 'Genap' : 'Ganjil'; });
            }, child: Text('Cek')),
            SizedBox(height: 16),
            Text(hasil),
          ],
        ),
      ),
    );
  }
}

class JumlahTotalPage extends StatefulWidget {
  @override
  State<JumlahTotalPage> createState() => StateJumlahTotalPage();
}

class StateJumlahTotalPage extends State<JumlahTotalPage> {
  TextEditingController angka = TextEditingController();
  String hasil = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Jumlah Total Angka')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: angka, decoration: InputDecoration(labelText: 'Masukkan angka, pisahkan dengan koma'), keyboardType: TextInputType.text),
            ElevatedButton(onPressed: () {
              List<String> arr = angka.text.split(',');
              int total = 0;
              for (var s in arr) {
                total += int.tryParse(s.trim()) ?? 0;
              }
              setState(() { hasil = 'Jumlah total: $total'; });
            }, child: Text('Hitung Total')),
            SizedBox(height: 16),
            Text(hasil),
          ],
        ),
      ),
    );
  }
}
