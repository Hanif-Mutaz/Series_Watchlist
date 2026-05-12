import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Profil",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.person), text: "Biodata"),
              Tab(icon: Icon(Icons.check_circle), text: "Ditonton"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1 — Biodata
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.deepPurple,
                    child: Icon(Icons.person, size: 52, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Asep Ujang",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Movie 🎬",
                    style: TextStyle(color: Colors.black45),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _statBox("5", "Ditonton"),
                      _statBox("2", "Wishlist"),
                      _statBox("4", "Series"),
                    ],
                  ),

                  const SizedBox(height: 20),
                  _infoRow(Icons.favorite, "Genre Favorit", "SIKOPAT"),
                  _infoRow(Icons.star, "Film Terbaik", "G30s PKI"),
                  _infoRow(Icons.location_on, "Kota", "KONOHA"),
                ],
              ),
            ),

            // Tab 2 — Ditonton
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _watchedItem("G30s PKI", "SIKOPAT • 10000"),
                _watchedItem("Mia Khal", "Action • 2008"),
                _watchedItem("Inception", "Sci-Fi • 2010"),
                _watchedItem("Parasite", "Drama • 2019"),
                _watchedItem("Whiplash", "Drama • 2014"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black45),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 18),
          const SizedBox(width: 10),
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _watchedItem(String judul, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 4)],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFEDE7F6),
            child: Icon(Icons.movie, color: Colors.deepPurple),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  sub,
                  style: const TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
    );
  }
}
