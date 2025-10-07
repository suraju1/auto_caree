import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingconfirmed.dart';

class BookingDetailsScreen extends StatefulWidget {
  const BookingDetailsScreen({super.key});

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  // Controllers
  final TextEditingController bikeNameController = TextEditingController(
    text: "KTM Duke 390",
  );
  final TextEditingController bikeModelController = TextEditingController(
    text: "2018 BS4",
  );
  final TextEditingController notesController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  // Dropdown for Service Type
  final List<String> serviceTypes = [
    "General Service",
    "Complete Service",
    "Spare Change",
    "Emergency Service",
  ];
  String selectedServiceType = "General Service";

  // Dropdown for Delivery Mode
  final List<String> deliveryModes = [
    "Pick-up",
    "Drop at doorstep",
    "Self-collect",
  ];
  String selectedDeliveryMode = "Pick-up";

  // Date & Time
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  void dispose() {
    bikeNameController.dispose();
    bikeModelController.dispose();
    notesController.dispose();
    addressController.dispose();
    super.dispose();
  }

  // Function to pick Date
  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  // Function to pick Time
  Future<void> _pickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  // Function to simulate selecting address from map
  Future<void> _pickAddressFromMap() async {
    // 👉 Here you would integrate Google Maps / Place Picker
    // For demo, I will just set a dummy address
    setState(() {
      addressController.text = "MG Road, Pune, Maharashtra, India";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5E3A87),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),

            // White card
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bike info
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 28,
                            backgroundImage: NetworkImage(
                              "https://via.placeholder.com/150",
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Orange KTM",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("Service, conditioner"),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 18,
                                  ),
                                  SizedBox(width: 4),
                                  Text("4.8"),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        "Booking details",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Editable Fields
                      buildEditableField("Bike Name", bikeNameController),
                      buildEditableField("Bike Model", bikeModelController),

                      // Dropdown for Service Type
                      buildDropdownField(
                        "Service Type",
                        serviceTypes,
                        selectedServiceType,
                        (value) {
                          setState(() => selectedServiceType = value!);
                        },
                      ),

                      // Date Picker
                      buildDateTimeField(
                        "Service Date",
                        selectedDate == null
                            ? "Select Date"
                            : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        Icons.calendar_today,
                        () => _pickDate(context),
                      ),

                      // Time Picker
                      buildDateTimeField(
                        "Pick up time",
                        selectedTime == null
                            ? "Select Time"
                            : selectedTime!.format(context),
                        Icons.access_time,
                        () => _pickTime(context),
                      ),

                      // Delivery Mode Dropdown
                      buildDropdownField(
                        "Delivery Mode",
                        deliveryModes,
                        selectedDeliveryMode,
                        (value) {
                          setState(() => selectedDeliveryMode = value!);
                        },
                      ),

                      // Address Picker
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TextField(
                          controller: addressController,
                          readOnly: true,
                          decoration: InputDecoration(
                            labelText: "Pickup/Delivery Address",
                            hintText: "Select from map",
                            suffixIcon: IconButton(
                              icon: const Icon(
                                Icons.location_on,
                                color: Colors.red,
                              ),
                              onPressed: _pickAddressFromMap,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        "Add notes",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: notesController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: "Example: Kindly add the coolant check-up",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                      ),

                      const SizedBox(height: 28),
                      Center(
                        child: ElevatedButton(
                          onPressed: () {
                            String bikeName = bikeNameController.text;
                            String model = bikeModelController.text;
                            String notes = notesController.text;
                            String address = addressController.text;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Saved: $bikeName | $model | Service: $selectedServiceType | Date: ${selectedDate != null ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}" : "Not Selected"} | Time: ${selectedTime != null ? selectedTime!.format(context) : "Not Selected"} | Delivery: $selectedDeliveryMode | Address: $address | Notes: $notes",
                                ),
                              ),
                            );
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BookingConfirmedScreen()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 80,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Confirm",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable editable field
  Widget buildEditableField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  // Reusable dropdown field
  Widget buildDropdownField(
    String label,
    List<String> items,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            items:
                items
                    .map(
                      (type) =>
                          DropdownMenuItem(value: type, child: Text(type)),
                    )
                    .toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  // Reusable date/time field
  Widget buildDateTimeField(
    String label,
    String hint,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        readOnly: true,
        onTap: onTap,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          suffixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}