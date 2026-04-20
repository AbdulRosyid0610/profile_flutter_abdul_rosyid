import 'package:flutter/material.dart';
import 'page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan Stack untuk menumpuk dekorasi lingkaran di belakang kartu
      body: Stack(
        children: [
          // 1. Background Dasar (Peach Terang)
          Container(color: const Color(0xFFFFE5D9)),

          // 2. Dekorasi Lingkaran Atas
          Positioned(
            top: -50,
            left: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 15, 213, 240),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // 3. Dekorasi Lingkaran Bawah
          Positioned(
            bottom: -60,
            right: -20,
            child: Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 15, 213, 240),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // 4. Konten Utama (Kartu)
          Center(
            child: Container(
              width: 350,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 0, // Tanpa bayangan agar sesuai gambar
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                // Warna Cream sesuai referensi
                color: const Color.fromARGB(255, 8, 190, 218), 
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Foto Profil dengan CircleAvatar
                      CircleAvatar(
                        radius: 80,
                        backgroundColor: Colors.white.withOpacity(0.5),
                        child: const CircleAvatar(
                          radius: 75,
                          backgroundImage: AssetImage("Images/Fotowk12410134 Abdul Rosyid(1).jpg"),
                        ),
                      ),
                      const SizedBox(height: 25),
                      
                      // Nama Profil
                      const Text(
                        "Abdul Rosyid",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      
                      // Deskripsi / Status
                      const Text(
                        "Vocational High School Student",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.0,
                         color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Tombol See More
                      SizedBox(
                        width: 150,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const Page2()),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.black54,
                          ),
                          child: const Text("See More"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}