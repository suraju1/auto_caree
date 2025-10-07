import 'package:flutter/material.dart';
import 'package:flutter_application_1/payment_screen.dart';
import 'package:lottie/lottie.dart';


class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({Key? key}) : super(key: key);

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  
    bool download = true;

    void toggle() {
      setState(() {
        download = !download;
      });
    }
    

  @override
  Widget build(BuildContext context) {
    final darkPurple = Color.fromARGB(255, 15, 15, 16);
    final orangeAccent = Color(0xFFF9A825);
    final lightGray = Colors.grey[900];

    const items = [
      {'item': 'Engine Oil', 'qty': '1.5', 'cost': '1350.00'},
      {'item': 'Oil filter', 'qty': '1', 'cost': '213.00'},
      {'item': 'Air filter', 'qty': '1', 'cost': '247.00'},
      {'item': 'Spark plug', 'qty': '1', 'cost': '609.00'},
      {'item': 'O-ring', 'qty': '1', 'cost': '29.00'},
      {'item': 'Labour charge', 'qty': '1', 'cost': '800.00'},
    ];

    double subTotal = 3248.00;
    double tax = 584.64;
    double total = 3248.64;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: darkPurple,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Invoice',
          style: TextStyle(
            color: orangeAccent,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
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
                  child: Column(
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
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          SizedBox(width: 4),
                          Text(
                            '4.5',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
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
              'Invoice',
              style: TextStyle(
                color: orangeAccent,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              'ID: 84849641984',
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
            SizedBox(height: 24),
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: lightGray,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          'Item',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'Qty',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'Cost',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  Divider(color: Colors.white, thickness: 1, height: 16),
                  ...items.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text(
                              e['item']!,
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              e['qty']!,
                              style: TextStyle(color: Colors.white70),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              e['cost']!,
                              style: TextStyle(color: Colors.white70),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(color: Colors.white, thickness: 1, height: 16),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Tax 18%', style: TextStyle(color: Colors.white70)),
                      SizedBox(width: 24),
                      Text(
                        '₹${tax.toStringAsFixed(2)}',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Sub Total', style: TextStyle(color: Colors.white)),
                      SizedBox(width: 24),
                      Text(
                        '₹${subTotal.toStringAsFixed(2)}',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white),
                    ),
                    child: Text(
                      'TOTAL BILL : ₹${total.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: toggle,
                  
                  child:  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                       ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(24),
                         child: Container(
                          height: 50,
                          width: 50,
                          color: Colors.white54,
                           child: Lottie.asset(
                              download ? "assets/animations/download.json" : "assets/animations/Checked.json",
                              
                             height: 70,width: 70,fit: BoxFit.cover
                            ),
                         ),
                       ),
                        Text(
                          download ? "Download":"Downloaded",
                          style: TextStyle(color: Colors.white),
                        )
                        
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Contact service',
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orangeAccent,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => PaymentScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Make payment',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
