import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Food()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.network(
          'https://imgs.search.brave.com/GLmQmTl6peQG66djku3cnw1Q1QHFJHa5pFXN7WUWmNg/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly92ZWN0/b3JzZWVrLmNvbS93/cC1jb250ZW50L3Vw/bG9hZHMvMjAyMC8x/Mi9GT09EUEFOREEt/bG9nby12ZWN0b3Iu/cG5n',
          width: 200,
          height: 200,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'Food Panda',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            );
          },
        ),
      ),
    );
  }
}

class Food extends StatelessWidget {
  const Food({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              '50% off',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w800,
                color: Colors.yellow,
                fontFamily: 'Pacifico', // Make sure font is added in pubspec.yaml
              ),
            ),
          ),
          Text(
            'your first order',
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w800,
              color: Colors.yellow,
              fontFamily: 'Pacifico',
            ),
          ),
          Text(
            '+6, pizza only on Rs.499',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 20),
          Container(
            height: 300,
            width: 300,
            margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            decoration: BoxDecoration(
              color: Colors.yellow,
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 20,
                  offset: Offset(20, 20),
                ),
              ],
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.pexels.com/photos/5903264/pexels-photo-5903264.jpeg',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
         Row(children: [
           Container(
             height: 50,
             width: 200,
             decoration: BoxDecoration(
               color: Colors.green,
               borderRadius: BorderRadius.circular(10),
               boxShadow: const [
                 BoxShadow(
                   color: Colors.black,
                   blurRadius: 20,
                   offset: Offset(10, 10),
                 ),
               ],
             ),
             child: const Center(
               child: Text(
                 'BROAD BRAND\nPizza',
                 textAlign: TextAlign.center,

                 style: TextStyle(
                   fontWeight: FontWeight.bold,
                   color: Colors.black,
                 ),
               ),
             ),
           ),
           Text('T&CS Apply',style: TextStyle(color: Colors.white),)
         ],)
        ],
      ),
    );
  }
}