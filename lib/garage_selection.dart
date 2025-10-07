import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_application_1/HomeScreen.dart';
import 'package:flutter_application_1/all_booking_Screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

// ------------------- MAIN SCREEN WITH BOTTOM NAV -------------------
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const BookingsScreen()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }

  final List<Widget> pages = [
    const HomePage(),
    const BookingsScreen(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        //currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF3E2165),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _onItemTapped(context, index);
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online_outlined),
            label: 'Booking',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ------------------- HOME PAGE (No Scaffold!) -------------------
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedSort = 'Sort by';
  String selectedFilter = 'All';

  final List<String> sortOptions = [
    'Sort by',
    'Distance',
    'Rating',
    'Price Estimate',
  ];

  final List<String> filterOptions = ['All', 'Authorized', 'Third-party'];

  final List<String> carouselImages = [
    'https://i.pinimg.com/736x/d3/bc/94/d3bc94c858af8e698bbe4c69a5462578.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQj31pBf_5tBJ-EXgQ_ynk6C0BIhCrqCW-MEw&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFyOU7ewB89ROXBRIF-NeYLPh9W1e-v8yHCOgE0COc5aPUjyYmuDtAPZJqAU_zG_K3jXM&usqp=CAU',
  ];

  final List<ServiceCenter> serviceCenters = [
    ServiceCenter(
      name: 'Go Mechanics',
      location: 'FC Road Pune',
      distanceKm: 15,
      rating: 4.5,
      estimateINR: 3500,
      imageUrl:
          'https://mir-s3-cdn-cf.behance.net/project_modules/1400/94fa307342899.594e7ff8c1985.jpg',
      isAuthorized: true,
    ),
    ServiceCenter(
      name: 'Grease Guys',
      location: 'FC Road Pune',
      distanceKm: 21,
      rating: 4.0,
      estimateINR: 2500,
      imageUrl:
          'https://content.jdmagicbox.com/v2/comp/bangalore/t8/080pxx80.xx80.121127153544.m8t8/catalogue/g-s-motor-bike-garage-kasavanahalli-bangalore-motorcycle-repair-and-services-1km4eiroqj.jpg',
      isAuthorized: false,
    ),
    ServiceCenter(
      name: 'Crank Moto',
      location: 'Saibaba Colony, Coimbatore',
      distanceKm: 6,
      rating: 3.8,
      estimateINR: 2000,
      imageUrl:
          'https://i.pinimg.com/736x/1e/aa/e4/1eaae4be662ff5baab80a158b6dc9821.jpg',
      isAuthorized: true,
    ),
    ServiceCenter(
  name: 'AutoCare Hub',
  location: 'Baner, Pune',
  distanceKm: 8,
  rating: 4.3,
  estimateINR: 2800,
  imageUrl: 'https://media.gettyimages.com/id/1272126026/photo/auto-mechanic-examining-engine-of-car.jpg?s=612x612&w=gi&k=20&c=6zP4O_Ai4ohIHrr_q6X2TbkHAdqfxRUeWu4U-cqWz2M=',
  isAuthorized: false,
),

ServiceCenter(
  name: 'Speedy Motors',
  location: 'Kothrud, Pune',
  distanceKm: 12,
  rating: 4.7,
  estimateINR: 4200,
  imageUrl: 'https://www.shutterstock.com/image-photo/jodhpur-india-december-05-2024-260nw-2580400799.jpg',
  isAuthorized: true,
),

ServiceCenter(
  name: 'Prime Auto Solutions',
  location: 'Viman Nagar, Pune',
  distanceKm: 10,
  rating: 4.2,
  estimateINR: 3100,
  imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQjjT49kc3Uc4Z_MDnRwBracvq2s0il6l9V1BArkUjrz5G1Pr9Qu7tPUnOVctB_lrZV-Z8&usqp=CAU',
  isAuthorized: false,
),



  ];

  @override
  Widget build(BuildContext context) {
    List<ServiceCenter> filteredCenters;
    if (selectedFilter == 'All') {
      filteredCenters = List.from(serviceCenters);
    } else if (selectedFilter == 'Authorized') {
      filteredCenters = serviceCenters.where((c) => c.isAuthorized).toList();
    } else {
      filteredCenters = serviceCenters.where((c) => !c.isAuthorized).toList();
    }

    if (selectedSort == 'Distance') {
      filteredCenters.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    } else if (selectedSort == 'Rating') {
      filteredCenters.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (selectedSort == 'Price Estimate') {
      filteredCenters.sort((a, b) => a.estimateINR.compareTo(b.estimateINR));
    }

    return SafeArea(
      
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Service centres near you...',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.grey[900],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: DropdownButton<String>(
                    value: selectedSort,
                    underline: const SizedBox(),
                    icon: const Icon(Icons.keyboard_arrow_down, size: 22),
                    items:
                        sortOptions
                            .map(
                              (s) => DropdownMenuItem(
                                value: s,
                                child: Text(
                                  s,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedSort = value;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Carousel
            CarouselSlider(
              options: CarouselOptions(
                height: 160,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.85,
              ),
              items:
                  carouselImages
                      .map(
                        (imgUrl) => ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            imgUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      )
                      .toList(),
            ),
            const SizedBox(height: 16),

            // Filter buttons
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filterOptions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final filter = filterOptions[index];
                  final isSelected = filter == selectedFilter;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? const Color(0xFF3E2165)
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color:
                              isSelected
                                  ? const Color(0xFF3E2165)
                                  : Colors.grey.shade400,
                        ),
                      ),
                      child: Text(
                        filter,
                        style: TextStyle(
                          color:
                              isSelected ? Colors.white : Colors.grey.shade800,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Service centers
            Expanded(
              child: ListView.builder(
                itemCount: filteredCenters.length,
                itemBuilder: (context, index) {
                  final center = filteredCenters[index];
                  return ServiceCenterCard(
                    center: center,
                    onBookPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingDetailsScreen(center: center),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------- BOOKING PAGE -------------------
class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Booking Page',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ------------------- PROFILE PAGE -------------------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Profile Page',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ------------------- BOOKING DETAILS SCREEN -------------------
class BookingDetailsScreen extends StatelessWidget {
  final ServiceCenter center;
  const BookingDetailsScreen({super.key, required this.center});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E2165),
        title: Text(center.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(center.imageUrl, height: 200, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(
              center.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              center.location,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16),
                const SizedBox(width: 4),
                Text('${center.distanceKm.toStringAsFixed(1)} km'),
                const SizedBox(width: 16),
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(center.rating.toStringAsFixed(1)),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Estimated Price: ${center.estimateINR} INR',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      center.isAuthorized ? Colors.green : Colors.orange,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Booking confirmed at ${center.name}'),
                    ),
                  );
                },
                child: const Text(
                  'Confirm Booking',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ------------------- SERVICE CENTER MODEL & CARD -------------------
class ServiceCenter {
  final String name;
  final String location;
  final double distanceKm;
  final double rating;
  final int estimateINR;
  final String imageUrl;
  final bool isAuthorized;

  ServiceCenter({
    required this.name,
    required this.location,
    required this.distanceKm,
    required this.rating,
    required this.estimateINR,
    required this.imageUrl,
    required this.isAuthorized,
  });
}

class ServiceCenterCard extends StatelessWidget {
  final ServiceCenter center;
  final VoidCallback onBookPressed;
  const ServiceCenterCard({
    super.key,
    required this.center,
    required this.onBookPressed,
  });

  @override
  Widget build(BuildContext context) {
    Color badgeColor = center.isAuthorized ? Colors.green : Colors.orange;
    String badgeText = center.isAuthorized ? 'Authorized' : 'Third-party';
    Color estimateButtonColor =
        center.isAuthorized ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              bottomLeft: Radius.circular(14),
            ),
            child: Image.network(
              center.imageUrl,
              height: 100,
              width: 110,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          center.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          badgeText,
                          style: TextStyle(
                            color: badgeColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    center.location,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  // Distance + rating
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text('${center.distanceKm.toStringAsFixed(1)} km'),
                      const SizedBox(width: 12),
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(center.rating.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Estimate + book button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Estimate: ${center.estimateINR} INR',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: estimateButtonColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 8,
                          ),
                        ),
                        onPressed:(){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>HomeScreen()));
                        },                       
                        child: const Text(
                          'Book Now',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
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