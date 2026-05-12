import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, String>> filmList = [
    {
      "judul": "G30s PKI",
      "genre": "SIKOPAT",
      "tahun": "1000",
      "status": "Sudah Ditonton",
    },
    {
      "judul": "Mia Khal",
      "genre": "Action",
      "tahun": "2008",
      "status": "Sudah Ditonton",
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Sudah Ditonton":
        return Colors.green;
      case "Sedang Ditonton":
        return Colors.orange;
      default:
        return Colors.deepPurple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "🎬 Watchlist",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Container(
            width: double.infinity,
            height: 160,
            color: Colors.deepPurple.shade100,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.movie_filter, size: 48, color: Colors.deepPurple),
                SizedBox(height: 8),
                Text(
                  "Catat semua tontonan favoritmu!",
                  style: TextStyle(fontSize: 15, color: Colors.deepPurple),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              "Daftar Film",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // ListView
          Expanded(
            child: ListView.builder(
              itemCount: filmList.length,
              itemBuilder: (context, index) {
                final film = filmList[index];
                return GestureDetector(
                  onTap: () => Get.to(DetailScreen(film: film)),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 4),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.movie,
                          color: Colors.deepPurple,
                          size: 36,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                film["judul"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                "${film["genre"]!} • ${film["tahun"]!}",
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _statusColor(
                              film["status"]!,
                            ).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            film["status"]!,
                            style: TextStyle(
                              fontSize: 10,
                              color: _statusColor(film["status"]!),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
