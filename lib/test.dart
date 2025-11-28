import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // HEADER
            Row(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage("assets/profile.jpg"),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Hello 👋"),
                    Text("Alex Carter",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.notifications_none),
              ],
            ),

            const SizedBox(height: 20),

            // SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: const [
                  Icon(Icons.search),
                  SizedBox(width: 10),
                  Text("Search for any service.."),
                  Spacer(),
                  Icon(Icons.settings),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // BANNER IMAGE
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset("assets/banner.png", fit: BoxFit.cover),
            ),

            const SizedBox(height: 25),

            // MOST BOOKED SERVICES
            Row(
              children: const [
                Text("Most Booked Services",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Spacer(),
                Text("View all",
                    style: TextStyle(color: Colors.blue, fontSize: 14)),
              ],
            ),

            const SizedBox(height: 15),

            // GRID OF ICONS
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 4,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.9,
              children: const [
                _ServiceIcon(Icons.build, "Plumber"),
                _ServiceIcon(Icons.electrical_services, "Electrician"),
                _ServiceIcon(Icons.handyman, "Carpenter"),
                _ServiceIcon(Icons.format_paint, "Painter"),

                _ServiceIcon(Icons.construction, "Mason"),
                _ServiceIcon(Icons.precision_manufacturing, "Welder"),
                _ServiceIcon(Icons.roofing, "Roofer"),
                _ServiceIcon(Icons.more_horiz, "More"),
              ],
            ),

            const SizedBox(height: 25),

            // POPULAR NEAR YOU
            Row(
              children: const [
                Text("Popular Near You",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Spacer(),
                Text("View all",
                    style: TextStyle(color: Colors.blue, fontSize: 14)),
              ],
            ),

            const SizedBox(height: 15),

            // CARD EXPERT PLUMBING
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  // PROFILE IMAGE + BADGE dalam STACK
                  Container(
                    width: 70,
                    height: 70,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child:
                                Image.asset("assets/plumber.jpg", fit: BoxFit.cover),
                          ),
                        ),
                        Positioned(
                          bottom: -5,
                          right: -5,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.star,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // TEXT SECTION
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Expert Plumbing",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text("\$45"),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.amber),
                            SizedBox(width: 4),
                            Text("4.5 (120 reviews)")
                          ],
                        ),
                      ],
                    ),
                  ),

                  // LABEL “Plumber”
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                        color: Colors.orange[300],
                        borderRadius: BorderRadius.circular(10)),
                    child: const Text("Plumber"),
                  )
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),

      // BOTTOM NAV (DEMO)
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}

// --- COMPONENT SERVICE ICON ---
class _ServiceIcon extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ServiceIcon(this.icon, this.title);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 40, color: Colors.blue),
        const SizedBox(height: 5),
        Text(title),
      ],
    );
  }
}
