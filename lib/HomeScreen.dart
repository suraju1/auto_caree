import 'package:flutter/material.dart';
import 'package:flutter_application_1/complete_repair.dart';
import 'package:flutter_application_1/emergency_help.dart';
import 'package:flutter_application_1/general_service.dart';
import 'package:flutter_application_1/spare_change.dart';
import 'package:google_fonts/google_fonts.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.poppinsTextTheme()),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NewScreen(
          title: ["Home", "Bookings", "Service Status", "Profile"][index],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 📱 Get screen width and height
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.location_on, color: Colors.deepPurple, size: width * 0.06),
            SizedBox(width: width * 0.02),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pune",
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Maharashtra",
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: width * 0.035,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Icon(Icons.notifications_none, color: Colors.black, size: width * 0.065),
          SizedBox(width: width * 0.04),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(width * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search Shop name, Service type...",
                hintStyle: GoogleFonts.poppins(fontSize: width * 0.035),
                prefixIcon: Icon(Icons.search, size: width * 0.06),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(vertical: height * 0.015),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(width * 0.03),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: height * 0.025),

            // 🧾 Reminder card
            Container(
              padding: EdgeInsets.all(width * 0.04),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.03),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      "You don’t have any active bookings!",
                      style: GoogleFonts.poppins(fontSize: width * 0.035),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const NewScreen(title: "Book Now"),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.012,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(width * 0.02),
                      ),
                    ),
                    child: Text(
                      "Book Now",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: width * 0.035,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.025),

            // 🔧 What are you looking for?
            Text(
              "What are you looking for?",
              style: GoogleFonts.poppins(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.015),

            // 🧩 GridView with responsive cards
            GridView.count(
              crossAxisCount: width < 600 ? 2 : 4, // Responsive for larger screens
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: width * 0.03,
              mainAxisSpacing: width * 0.03,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>GeneralServicePage()));
                  },
                  child: serviceCard("assets/generalservice.jpeg", "General service", width, height)),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>CompleteRepairPage()));
                  },
                  child: serviceCard("assets/completerepair.jpeg", "Complete repair", width, height)),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SpareChangePage()));
                  },
                  child: serviceCard("assets/sparechange.jpeg", "Spare Change", width, height)),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>EmergencyHelpPage()));
                  },
                  child: serviceCard("assets/Punctureassits.jpeg", "Puncture Assist", width, height)),
              ],
            ),
            SizedBox(height: height * 0.025),

            // 💸 Offers
            Text(
              "Offers for you!",
              style: GoogleFonts.poppins(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.015),

            Container(
              height: height * 0.2,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.03),
                image: const DecorationImage(
                  image: AssetImage("assets/bike_offer.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: EdgeInsets.all(width * 0.04),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.03),
                  color: Colors.black.withOpacity(0.6),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "General service\nStarts @ Just\n799 INR",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: width * 0.05,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // 🧭 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.poppins(fontSize: width * 0.03),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: width * 0.03),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Bookings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_ind_rounded),
            label: "Service Status",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // Responsive Service Card
  Widget serviceCard(String imgPath, String title, double width, double height) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(width * 0.03),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imgPath, height: height * 0.08),
          SizedBox(height: height * 0.01),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: width * 0.035,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class NewScreen extends StatelessWidget {
  final String title;
  const NewScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.045,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Center(
        child: Text(
          "Welcome to $title Screen!",
          style: GoogleFonts.poppins(fontSize: width * 0.045,),
        ),
      ),
    );
  }
}
