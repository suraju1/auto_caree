import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class EmergencyHelpPage extends StatefulWidget {
  const EmergencyHelpPage({super.key});

  @override
  State<EmergencyHelpPage> createState() => _EmergencyHelpPageState();
}

class _EmergencyHelpPageState extends State<EmergencyHelpPage> {
  final List<String> helps = [
    "Call Mechanic",
    "On-road breakdown help",
    "Tyre repair",
    "Battery jump-start",
    "Fuel delivery",
    "Minor fix on location",
    "Towing service",
  ];

  final Set<int> selectedHelps = {};

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Emergency Help", style: GoogleFonts.poppins()),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: helps.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedHelps.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedHelps.add(index);
                          } else {
                            selectedHelps.remove(index);
                          }
                        });
                      },
                      title: Text(
                        helps[index],
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      activeColor: Colors.deepPurple,
                      secondary: const Icon(Icons.emergency_outlined,
                          color: Colors.red),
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
                        "Booking ${selectedHelps.length} emergency services"),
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
