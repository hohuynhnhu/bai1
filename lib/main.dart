import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,size: 40), // Nút quay về
          onPressed: () {
            Navigator.pop(context); // Quay lại trang trước
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.note,size: 40,color: Colors.red,),
            onPressed: () {},
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 100, // Kích thước ảnh
              backgroundImage: AssetImage('assets/avatar.jpg'), // ảnh trong thư mục assets
            ),

            const SizedBox(height: 20),

             Text(
              'Hồ Huỳnh Nhu',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),
            Text(
              'MSSV: 2251120433',
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
