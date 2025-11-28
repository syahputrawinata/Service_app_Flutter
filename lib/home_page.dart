import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20,),
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage("assets/images/profile.jpg"),
                ),
                SizedBox(height: 10, width: 10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hallo 🖐️"),
                    Text("Syahputra Winata", style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.notifications_none),
              ],
            ),

            SizedBox(height: 20,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  height: 48,
                  width: 400,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: "Search for any service..",
                            border: InputBorder.none,
                            isCollapsed: true, // biar teksnya rapet kayak desain
                          ),
                        ),
                      ),
                      Icon(Icons.search),
                    ],
                  ),
                ),

                SizedBox(height: 10,),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  height: 48,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.settings),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20,),

            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset("assets/images/Gradient zero commission sale banner _ Free Vector.jpg", fit: BoxFit.cover,),
            ),
            
            SizedBox(height: 25,),

            Row(
              children: [
                Text("Most Booked Services",style: 
                  TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Text("View All", style: 
                  TextStyle(
                    color: Colors.blue,
                    fontSize: 14,
                  )
                )
              ],
            ),

            SizedBox(height: 15,),

            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 4,
              physics: NeverScrollableScrollPhysics(),
              childAspectRatio: 0.9,
              children: [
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

            SizedBox(height: 15,),

            Row(
              children: [
                Text("Popular Near You",style:
                  TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold
                  )
                ),
                Spacer(),
                Text("View all",style: 
                  TextStyle(
                    color: Colors.blue, 
                    fontSize: 14
                  )
                ),
              ],
            ),

            SizedBox(height: 15,),

            Column(
              children: [
                _PopularServiceCard(
                  title: "Expert Plumbing",
                  price: "\$45",
                  rating: 4.5,
                  reviews: 120,
                  category: "Plumber",
                  image: "assets/images/profile.jpg",
                ),

                SizedBox(height: 16),

                _PopularServiceCard(
                  title: "Electric Repair",
                  price: "\$50",
                  rating: 4.7,
                  reviews: 98,
                  category: "Electrician",
                  image: "assets/images/profile.jpg",
                ),
              ],
            )

          ],
        ),
      ),
    );
  }
}

Widget _ServiceIcon(IconData icon, String title) {
  return Column(
    children: [
      Icon(icon, size: 40, color: Colors.blue),
      SizedBox(height: 5),
      Text(title),
    ],
  );
}

Widget _PopularServiceCard({
  required String title,
  required String price,
  required double rating,
  required int reviews,
  required String category,
  required String image,
}) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // == ROW ATAS ==
        Row(
          children: [
            // PROFILE IMAGE + BADGE
            Container(
              width: 70,
              height: 70,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    bottom: -5,
                    right: -5,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.star,
                          color: Colors.white, size: 16),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 4),
                  Text(price),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star,
                          size: 16, color: Colors.amber),
                      SizedBox(width: 4),
                      Text("$rating ($reviews reviews)"),
                    ],
                  ),
                ],
              ),
            ),

            // CATEGORY
            Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(category),
            )
          ],
        ),

        SizedBox(height: 12),

        // == 2 BUTTON ==
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300, width: 1.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "View Profile",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {},
                  child: Text(
                    "Book Now",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}