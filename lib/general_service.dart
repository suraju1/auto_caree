import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class GeneralServicePage extends StatefulWidget {
  const GeneralServicePage({super.key});

  @override
  State<GeneralServicePage> createState() => _GeneralServicePageState();
}

class _GeneralServicePageState extends State<GeneralServicePage> {
  final List<String> services = [
    "Engine oil check and replacement",
    "Air & oil filter cleaning",
    "Brake adjustment",
    "Chain lubrication",
    "Battery check",
    "Tyre pressure inspection",
    "Bike wash and polish",
  ];

  final Set<int> selectedServices = {};

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("General Service", style: GoogleFonts.poppins()),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Included Services",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: services.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedServices.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedServices.add(index);
                          } else {
                            selectedServices.remove(index);
                          }
                        });
                      },
                      title: Text(
                        services[index],
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      activeColor: Colors.deepPurple,
                      secondary: const Icon(Icons.check_circle_outline,
                          color: Colors.green),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          "Booking ${selectedServices.length} selected services"),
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
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
