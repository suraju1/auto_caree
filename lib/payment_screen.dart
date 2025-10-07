import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final List<String> cardImages = [
    "assets/red_credit_card.jpg",
    "assets/blue_credit_card.jpg",
    "assets/black_credit_card.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Make Payment",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 16, 132, 20),
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          
          Column(
            children: [
              Center(
                child: CarouselSlider(
                  items: cardImages.map((imagePath) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: const Offset(0, 6), // shadow below image
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          imagePath,
                          fit: BoxFit.contain,
                          width: double.infinity,
                        ),
                      ),
                    );
                  }).toList(),
                  options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.9,
                  ),
                ),
              ),
          
              SizedBox(height: 20),
              Text("payment Trough UPI"),
            
             
              _payment(
                logo: "assets/amazon.png",
                title: "amazon",
                subtitle: "",
              ),
              _payment(
                logo: "assets/paytm.png",
                title: "Paytm",
                subtitle: "",
              ),
              _payment(
                logo: "assets/paypal.png",
                title: "Paypal",
                subtitle: "",
              ),
              _payment(
                logo: "assets/flipcart.png",
                title: "flipcart",
                subtitle: " ",
              ),
              _payment(
                logo: "assets/phone_pay.png",
                title: "PhonePay",
                subtitle: "",
              ),
              
            ],
          ),
        ],
      ),
    );
  }

   _payment({String? logo, String? title, String? subtitle}) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        height: 90,
        width: 370,
      
        child: Card(
          elevation: 5,
          shadowColor: Colors.blueAccent,
          child: Padding(
            padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
            child: Row(
              children: [
                Image.asset(
                  "$logo",
                  height: 50,
                  width: 90,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 30),
                Padding(
                  padding: const EdgeInsets.only(top: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$title",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "$subtitle",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
