import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EdgeInsets Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const EdgeInsetsPage(),
    );
  }
}

class EdgeInsetsPage extends StatelessWidget {
  const EdgeInsetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE1D5E7), // Light purple AppBar background
        title: const Text(
          'Anino',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        elevation: 0,
      ),
      body: Container(
        color: const Color(0xFFFAF4FF), // Light lavender body background
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20), // Top spacing to match screenshot alignment
              
              // 1. EdgeInsets.all(30) - Red Box (Centered, padding inside)
              Center(
                child: Container(
                  color: const Color(0xFFEA4335), // Red
                  padding: const EdgeInsets.all(30),
                  child: const Text(
                    'EdgeInsets.all(30)',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20), // Spacing between Red and Yellow boxes

              // 2. EdgeInsets.symmetric - Yellow Box (Full width, symmetric padding inside)
              Container(
                color: const Color(0xFFFFEB3B), // Yellow
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 10,
                ),
                alignment: Alignment.center,
                child: const Text(
                  'EdgeInsets.symmetric(horizontal: 40, vertical: 10)',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 3. EdgeInsets.only - Blue Box (Centered, padding inside)
              Center(
                child: Container(
                  color: const Color(0xFF2196F3), // Blue
                  padding: const EdgeInsets.only(
                    left: 30,
                    top: 10,
                    right: 5,
                    bottom: 20,
                  ),
                  child: const Text(
                    'EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 20)',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 4. EdgeInsets.fromLTRB - Green Box (Centered, padding inside)
              Center(
                child: Container(
                  color: const Color(0xFF4CAF50), // Green
                  padding: const EdgeInsets.fromLTRB(10, 20, 30, 40),
                  child: const Text(
                    'EdgeInsets.fromLTRB(10, 20, 30, 40)',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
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
