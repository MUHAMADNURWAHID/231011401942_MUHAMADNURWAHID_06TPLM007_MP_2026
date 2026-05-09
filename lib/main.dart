import 'package:flutter/material.dart';

void main() {
  runApp(const UtsMuhamadNurWahidApp());
}

class UtsMuhamadNurWahidApp extends StatelessWidget {
  const UtsMuhamadNurWahidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  const WorkshopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        elevation: 0,
        centerTitle: true,

        leading: const Icon(Icons.menu, color: Colors.white),

        title: const Text(
          "Workshop Kampus",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: Colors.white),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          Text(
            "Daftar Workshop Tersedia",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),

          SizedBox(height: 8),

          Text(
            "Upgrade skill dan tambah pengalaman bareng workshop kampus terbaru",
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),

          SizedBox(height: 25),

          WorkshopCard(
            title: "Flutter Mobile Development",
            description:
                "Belajar membuat aplikasi mobile modern menggunakan Flutter",
            date: "10 Mei 2026",
            location: "Lab Komputer A",
            quota: "30 Peserta",
            image: "assets/flutter_workshop.png",
            buttonColor: Color(0xFF2563EB),
            gradient1: Color(0xFF0F172A),
            gradient2: Color(0xFF2563EB),
          ),

          SizedBox(height: 25),

          WorkshopCard(
            title: "UI/UX Modern Design",
            description: "Desain antarmuka yang menarik dan nyaman digunakan",
            date: "15 Mei 2026",
            location: "Aula Kampus",
            quota: "50 Peserta",
            image: "assets/uiux_workshop.png",
            buttonColor: Color(0xFFFF7A00),
            gradient1: Color(0xFF7C2D12),
            gradient2: Color(0xFFFF7A00),
          ),

          SizedBox(height: 25),

          WorkshopCard(
            title: "Website Fullstack Developer",
            description:
                "Kuasai pembuatan website modern dari frontend hingga backend",
            date: "20 Mei 2026",
            location: "Ruang Multimedia",
            quota: "40 Peserta",
            image: "assets/web_workshop.png",
            buttonColor: Color(0xFF10B981),
            gradient1: Color(0xFF022C22),
            gradient2: Color(0xFF10B981),
          ),
        ],
      ),
    );
  }
}

class WorkshopCard extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final String location;
  final String quota;
  final String image;
  final Color buttonColor;
  final Color gradient1;
  final Color gradient2;

  const WorkshopCard({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.quota,
    required this.image,
    required this.buttonColor,
    required this.gradient1,
    required this.gradient2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),

        gradient: LinearGradient(
          colors: [gradient1, gradient2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(22),

              child: Image.asset(
                image,
                height: 190,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            /// TITLE
            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            /// DESCRIPTION
            Text(
              description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            infoItem(Icons.calendar_today, "Tanggal", date),

            const SizedBox(height: 18),

            infoItem(Icons.location_on, "Lokasi", location),

            const SizedBox(height: 18),

            infoItem(Icons.people, "Kuota", quota),

            const SizedBox(height: 30),

            /// BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                onPressed: () {},

                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Daftar Sekarang",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(width: 10),

                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(icon, color: Colors.white, size: 24),
        ),

        const SizedBox(width: 15),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),

            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
