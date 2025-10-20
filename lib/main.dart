import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Profil Diri',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profil Saya'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        
        body: Builder(
          builder: (BuildContext innerContext) { 
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // 1. FOTO 
                  const CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('assets/images/mades.jpeg'), 
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // 2. NAMA (Text)
                  const Text(
                    'Annifa Ummayah Bassiroh',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontFamily: 'Roboto', 
                    ),
                  ),

                  // 3. INFORMASI JABATAN (Text)
                  const Text(
                    'Mahasiswa',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      letterSpacing: 2.5,
                    ),
                  ),

                  SizedBox(
                    width: 150.0,
                    child: Divider(
                      color: Colors.teal.shade100,
                      thickness: 1, // Kerapian
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // 4. NOMOR TELEPON (Card) 
                  Center(
                    child: Card( 
                      margin: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                        child: Row(

                          mainAxisSize: MainAxisSize.min, 
                          children: const <Widget>[
                            Icon(Icons.phone),
                            SizedBox(width: 10.0),
                            Text(
                              '081934887089',
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 30),

                  // 5. TOMBOL INTERAKTIF
                  ElevatedButton.icon(
                    onPressed: () {
                     
                      print('Tombol "Lihat Detail" Ditekan!');
                      
                      ScaffoldMessenger.of(innerContext).showSnackBar(
                        const SnackBar(
                          content: Text('Detail profil ditampilkan!'),
                          duration: Duration(seconds: 3),
                          behavior: SnackBarBehavior.floating, // Desain
                        ),
                      );
                    },
                    icon: const Icon(Icons.info_outline), 
                    label: const Text('Lihat Detail'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      backgroundColor: Colors.indigoAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25), // Desain
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
