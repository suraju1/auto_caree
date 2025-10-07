import 'package:flutter/material.dart';
//import 'package:flutter_application_1/bookingconfirmed.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class SpareChangePage extends StatefulWidget {
  const SpareChangePage({super.key});

  @override
  State<SpareChangePage> createState() => _SpareChangePageState();
}

class _SpareChangePageState extends State<SpareChangePage> {
  final List<String> spares = [
    "Tyre & tube replacement",
    "Battery replacement",
    "Brake pad change",
    "Spark plug change",
    "Chain & sprocket set",
    "Headlight & taillight change",
    "Seat cover replacement",
    "Air/oil filter replacement",
    "Genuine parts installation",
  ];

  final Set<int> selectedSpares = {};

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Spare Change", style: GoogleFonts.poppins()),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: spares.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedSpares.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedSpares.add(index);
                          } else {
                            selectedSpares.remove(index);
                          }
                        });
                      },
                      title: Text(
                        spares[index],
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      activeColor: Colors.deepPurple,
                      secondary: const Icon(Icons.handyman_outlined,
                          color: Colors.green),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Booking ${selectedSpares.length} spare change services"),
                  ),
                );
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BookingDetailsScreen()));
              },
              icon: const Icon(Icons.book_online, color: Colors.white),
              label: Text(
                "Book Service",
                style: GoogleFonts.poppins(
                  fontSize: width * 0.04,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
