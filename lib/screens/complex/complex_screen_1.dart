import 'package:flutter/material.dart';

class ComplexScreen1 extends StatelessWidget {
  const ComplexScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Meditate",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Horizontal Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildChip("All", true),
                    _buildChip("Bible In a Year", false),
                    _buildChip("Dailies", false),
                    _buildChip("Minutes", false),
                    _buildChip("November", false),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Large Banner Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCDDEC), // Light pink/orange
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage('https://picsum.photos/seed/moon/600/300'),
                    fit: BoxFit.cover,
                    opacity: 0.8,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 100), // Spacer for image
                    const Text(
                      "A Song of Moon",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      "Start with the basics",
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.favorite_border, size: 16),
                            SizedBox(width: 5),
                            Text("9 Sessions"),
                          ],
                        ),
                        Text(
                          "Start >",
                          style: TextStyle(
                            color: Colors.grey[800],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Grid of Cards
              Row(
                children: [
                  Expanded(
                    child: _buildSmallCard(
                      "The Sleep Hour",
                      "Ashna Mukherjee",
                      "3 Sessions",
                      const Color(0xFFF9C568), // Orange
                      'https://picsum.photos/seed/sleep/200/200',
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildSmallCard(
                      "Easy on the Mission",
                      "Peter Mach",
                      "5 minutes",
                      const Color(0xFFFCDDEC), // Pink
                      'https://picsum.photos/seed/mission/200/200',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _buildSmallCard(
                      "Relax with Me",
                      "Amanda James",
                      "3 Sessions",
                      const Color(0xFF5685FF), // Blue
                      'https://picsum.photos/seed/relax2/200/200',
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildSmallCard(
                      "Sun and Energy",
                      "Micheal Hiu",
                      "5 minutes",
                      const Color(0xFF039EA2), // Teal
                      'https://picsum.photos/seed/sun/200/200',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF039EA2),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: "Music"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildChip(String label, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Chip(
        label: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: isSelected ? const Color(0xFF039EA2) : Colors.grey[200],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSmallCard(String title, String author, String duration, Color color, String imageUrl) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              imageUrl,
              height: 80,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            author,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.favorite_border, size: 12, color: Colors.grey),
              const SizedBox(width: 5),
              Text(
                duration,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
              const Spacer(),
              const Text(
                "Start >",
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
