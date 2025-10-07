import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class CompleteRepairPage extends StatefulWidget {
  const CompleteRepairPage({super.key});

  @override
  State<CompleteRepairPage> createState() => _CompleteRepairPageState();
}

class _CompleteRepairPageState extends State<CompleteRepairPage> {
  final List<String> repairs = [
    "Engine diagnosis and repair",
    "Clutch and gear fix",
    "Suspension service",
    "Electrical wiring repair",
    "Brake pad/ Disc Pad replacement",
    "Body dent removal",
  ];

  final Set<int> selectedRepairs = {};

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Complete Repair", style: GoogleFonts.poppins()),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: repairs.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedRepairs.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedRepairs.add(index);
                          } else {
                            selectedRepairs.remove(index);
                          }
                        });
                      },
                      title: Text(
                        repairs[index],
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      activeColor: Colors.deepPurple,
                      secondary: const Icon(Icons.build_circle_outlined,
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
                        "Booking ${selectedRepairs.length} repair services"),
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
