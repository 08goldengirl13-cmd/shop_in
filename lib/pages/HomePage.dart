import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shop_in/pages/SignIn.dart';

import 'ProductsPage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  bool isSigned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Orqa fon ranglari va mavhum shakllar (Abstract Blobs Background)
          Container(
            color: const Color(0xFFFBECE0), // Och sarg'ish/krem fon rangi
          ),

          // Yuqoridagi to'q sariq/qizil shakl
          Positioned(
            top: -50,
            right: -30,
            child: ClipPath(
              clipper: TopBlobClipper(),
              child: Container(
                width: 250,
                height: 250,
                color: const Color(0xFFFF5B22), // Qizg'ish to'q sariq rang
              ),
            ),
          ),

          // Pastki chap tarafdagi sarg'ish shakl
          Positioned(
            bottom: 180,
            left: -80,
            child: ClipPath(
              clipper: BottomBlobClipper(),
              child: Container(
                width: 320,
                height: 220,
                color: const Color(0xFFFFB01D), // Sariq rang
              ),
            ),
          ),

          // 2. Asosiy Kontent (Matnlar va Tugma)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40), // StatusBar ostidagi masofa

                  // Logotip: SHOPIN
                  Center(
                    child: Text(
                      'S H O P I N',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF1E2F97), // To'q ko'k rang
                        letterSpacing: 4.0,
                      ),
                    ),
                  ),

                  // O'rta qismdagi matnlar bloki
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'Amazing shopping',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2F97),
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Experience a new way\nof shopping.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF3247A9), // Bir oz ochroq ko'k matn foni
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),

                  // "Explore" tugmasi
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: SizedBox(
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          if (isSigned==true){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => Products()));
                          }
                          else{
                            Navigator.push(context, MaterialPageRoute(builder: (context) => SignedIn()));
                          }
                          },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3B41C5),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12), // Yumaloqlik radiusi
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Explore',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopBlobClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(size.width, 0);
    path.lineTo(size.width * 0.3, 0);
    path.quadraticBezierTo(
      size.width * 0.1, size.height * 0.4,
      size.width * 0.4, size.height * 0.8,
    );
    path.quadraticBezierTo(
      size.width * 0.6, size.height * 1.0,
      size.width, size.height * 0.8,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class BottomBlobClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height * 0.2);
    path.quadraticBezierTo(
      size.width * 0.4, size.height * 0.1,
      size.width * 0.8, size.height * 0.4,
    );
    path.quadraticBezierTo(
      size.width * 1.0, size.height * 0.6,
      size.width * 0.7, size.height * 0.9,
    );
    path.quadraticBezierTo(
      size.width * 0.4, size.height * 1.1,
      0, size.height * 0.8,
    );
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}