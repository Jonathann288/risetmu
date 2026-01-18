import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final bool isSmallPhone = size.width < 360;
    final bool isTablet = size.width >= 600;

    final int gridCount = isTablet ? 3 : 2;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark, // 🔥 IKON HITAM
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================= HEADER =================
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    size.width * 0.05,
                    20,
                    size.width * 0.05,
                    20,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFF2CA6A4),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: isTablet
                            ? 300
                            : isSmallPhone
                                ? 300
                                : 250,
                        height: isTablet
                            ? 150
                            : isSmallPhone
                                ? 120
                                : 120,
                        child: Image.asset(
                          'assets/images/logo_care.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // ================= CONTENT =================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 33),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ================= SEARCH FIELD =================
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: SizedBox(
                          height: isSmallPhone ? 40 : 43,
                          child: TextField(
                            textAlign: TextAlign.left,
                            textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration(
                              hintText: 'Search',
                              suffixIcon: Padding(
                                padding:
                                    const EdgeInsets.only(right: 16, bottom: 2),
                                child: Icon(Icons.search,
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                    size: 20),
                              ),
                              filled: true,
                              fillColor: Colors.grey.shade100,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: const BorderSide(
                                  color: Color(0xFF2CA6A4),
                                  width: 2,
                                ),
                              ),
                              isDense: true,
                              contentPadding: const EdgeInsets.only(
                                left: 20,
                                right: 45,
                                top: 11,
                                bottom: 11,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Home Dashboard',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ================= BANNER =================
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final bool isTablet = constraints.maxWidth >= 600;
                          final bool isSmallPhone = constraints.maxWidth < 360;

                          final double cardHeight = isTablet
                              ? 220
                              : isSmallPhone
                                  ? 130
                                  : 160;

                          return Container(
                            width: double.infinity,
                            height: cardHeight,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 12,
                                  spreadRadius: 6,
                                  offset: const Offset(
                                      0, 6),
                                ),
                              ],
                              image: const DecorationImage(
                                image: AssetImage(
                                    'assets/images/banner_doctor.png'),
                                fit: BoxFit.cover,
                                alignment: Alignment.center,
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Daftar Bacaan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 60),

                      // ================= GRID RESPONSIVE =================
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 4,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: gridCount,
                          mainAxisSpacing: 70,
                          crossAxisSpacing: 16,
                          childAspectRatio: isTablet
                              ? 0.99
                              : isSmallPhone
                                  ? 0.70
                                  : 0.87,
                        ),
                        itemBuilder: (context, index) {
                          final data = [
                            {
                              'title': 'HOSPITALISASI\nANAK',
                              'image': 'assets/images/hospitalisasi.png',
                            },
                            {
                              'title': 'KECEMASAN\nPRE-OPERASI',
                              'image': 'assets/images/kecemasan.png',
                            },
                            {
                              'title': 'PROSEDUR\nPEMBEDAHAN',
                              'image': 'assets/images/operasi.png',
                            },
                            {
                              'title': 'ANESTESI',
                              'image': 'assets/images/anestesi.png',
                            },
                          ][index];

                          return _BacaanCard(
                            title: data['title']!,
                            image: data['image']!,
                            isTablet: isTablet,
                          );
                        },
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= CARD RESPONSIVE =================
class _BacaanCard extends StatelessWidget {
  final String title;
  final String image;
  final bool isTablet;

  const _BacaanCard({
    required this.title,
    required this.image,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isSmallPhone = width < 360;

    // ================= RESPONSIVE SIZE =================
    final double circleSize = isTablet
        ? 160
        : isSmallPhone
            ? 110
            : 130;

    // 🔥 KELUAR SEDIKIT (BUKAN SETENGAH)
    final double circleOffset = circleSize * 0.35;

    final double titleFontSize = isTablet
        ? 16
        : isSmallPhone
            ? 9
            : 13;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ================= CARD (DENGAN BORDER) =================
        Card(
          color: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(
              color: Color.fromARGB(255, 199, 199, 199),
              width: 2,
            ),
          ),
          child: Container(
            padding: EdgeInsets.only(
              top: circleSize / 2 + 10, // ruang untuk gambar
              left: 12,
              right: 12,
              bottom: 16,
            ),
            alignment: Alignment.bottomCenter,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
          ),
        ),

        // ================= GAMBAR BULAT (DI DEPAN CARD) =================
        Positioned(
          top: -circleOffset,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              width: circleSize,
              height: circleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: const Color.fromARGB(255, 199, 199, 199),
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.16),
                    blurRadius: 16,
                    spreadRadius: 2,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
