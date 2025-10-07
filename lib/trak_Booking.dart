import 'package:flutter/material.dart';
import 'package:flutter_application_1/scanner_screen.dart';
import 'package:lottie/lottie.dart';
//import 'package:trace_and_invoice/invoice_screen.dart';
//import 'package:trace_and_invoice/scanner_screen.dart';

class TrackBookingScreen extends StatelessWidget {
  const TrackBookingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final darkPurple = Color.fromARGB(255, 15, 15, 16);
    final orangeAccent = Color(0xFFF9A825);
    final lightGray = Colors.grey[900];

    Widget buildStep(String title, String date, {bool isActive = false}) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 6),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isActive ? Colors.green : Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: lightGray,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isActive ? Colors.white : Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    date,
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: darkPurple,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Track Booking',
          style: TextStyle(
            color: orangeAccent,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back,color: Colors.amber,),
          onPressed: () {
            Navigator.of(context).pop();
          },
          color: orangeAccent,
        ),
       
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Orange KTM',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Sathyroad, coimbatore',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          SizedBox(width: 4),
                          Text(
                            '4.5',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Track booking',
              style: TextStyle(
                color: orangeAccent,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'ID: 84849641984',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
            SizedBox(height: 24),
            buildStep('Service booked', '12-oct-2020 11:00'),
            SizedBox(height: 12),
            buildStep('Bike picked-up', '12-oct-2020 11:15'),
            SizedBox(height: 12),
            buildStep('Under service', '12-oct-2020 13:25'),
            SizedBox(height: 12),
            buildStep('Service evaluation', '12-oct-2020 15:05'),
            SizedBox(height: 12),
            buildStep('Ready for delivery', '12-oct-2020 15:15', isActive: true),
            SizedBox(height: 36),
           
            Lottie.asset("assets/animations/ready_to_go.json"),
            SizedBox(height: 30,),
             Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: orangeAccent,
                  padding: EdgeInsets.symmetric(horizontal: 48, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () {
                 Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ScannerScreen()));
                },
                child: Text(
                  'View Invoice',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}