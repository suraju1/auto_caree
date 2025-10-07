import 'package:flutter/material.dart';
import 'package:flutter_application_1/otp_verification.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    double sh = MediaQuery.of(context).size.height;
    double sw = MediaQuery.of(context).size.width;
    double baseFont = sw * 0.045; // Responsive font base

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_project.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(sw * 0.05),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: sh * 0.05),
                Image.asset(
                  "assets/project_logo.png",
                  height: sh * 0.18,
                  width: sw * 0.5,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: sh * 0.02),
                Text(
                  "Forget Password",
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontSize: baseFont * 1.8,
                        color: const Color.fromARGB(255, 194, 194, 194),
                      ),
                ),
                SizedBox(height: sh * 0.01),
                Text(
                  "Enter your email account to reset password",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: const Color.fromARGB(255, 183, 183, 183),
                        fontSize: baseFont * 0.9,
                      ),
                ),
                SizedBox(height: sh * 0.21),
                TextField(
                  
                  cursorHeight: sh * 0.04,
                  style: TextStyle(fontSize: baseFont * 1.1, color: Colors.white),
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white70.withOpacity(0.6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: Colors.white, width: 1.5),
        ),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.1),
                    contentPadding:
                     EdgeInsets.symmetric(vertical: 15, horizontal: sw * 0.04),
                    hintText: "Enter your email",
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Color.fromARGB(255, 154, 154, 154),
                    ),
                    hintStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: const Color.fromARGB(255, 121, 121, 121),
                          fontSize: baseFont,
                        ),
                  ),
                ),
                SizedBox(height: sh * 0.05),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const OtpVerification()),
                    );
                  },
                  child: Container(
                    height: sh * 0.06,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(sw * 0.025),
                    ),
                    child: Center(
                      child: Text(
                        "Send OTP",
                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: Colors.black,
                              fontSize: baseFont * 1.2,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: sh * 0.03),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    height: sh * 0.06,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 173, 173, 173),
                      borderRadius: BorderRadius.circular(sw * 0.025),
                    ),
                    child: Center(
                      child: Text(
                        "Cancel",
                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: Colors.black,
                              fontSize: baseFont * 1.2,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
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
