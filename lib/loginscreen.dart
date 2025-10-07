import 'package:flutter/material.dart';
import 'package:flutter_application_1/garage_selection.dart';
import 'package:flutter_application_1/signup.dart';
import 'package:flutter_application_1/forget_password.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    final sh = MediaQuery.of(context).size.height;
    final sw = MediaQuery.of(context).size.width;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,

        // ✅ Background image (full-screen responsive)
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_project.jpg"),
            fit: BoxFit.cover,
          ),
        ),

        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sw * 0.05,
            vertical: sh * 0.02,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    "assets/project_logo.png",
                    height: sh * 0.2,
                    width: sw * 0.5,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: sh * 0.05),

                Text(
                  "Sign in to your Account",
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontSize: 35 / textScale,
                        color: const Color.fromARGB(255, 194, 194, 194),
                      ),
                ),
                SizedBox(height: sh * 0.005),
                Text(
                  "Enter your email and password to log in",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: const Color.fromARGB(255, 155, 155, 155),
                        fontSize: 18 / textScale,
                      ),
                ),
                SizedBox(height: sh * 0.08),

                // ✅ Email Field
                TextField(
                  cursorHeight: sh * 0.035,
                  style: TextStyle(fontSize: 20 / textScale, color: Colors.white),
                  keyboardType: TextInputType.emailAddress,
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
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Color.fromARGB(255, 154, 154, 154),
                    ),
                    hintText: "Email",
                    hintStyle:
                        Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: const Color.fromARGB(255, 150, 150, 150),
                              fontSize: 18 / textScale,
                            ),
                  ),
                ),
                SizedBox(height: sh * 0.02),

                // ✅ Password Field
                TextField(
                  style: TextStyle(fontSize: 20 / textScale, color: Colors.white),
                  cursorHeight: sh * 0.035,
                  obscureText: isVisible,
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
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Color.fromARGB(255, 185, 185, 185),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isVisible = !isVisible;
                        });
                      },
                      icon: Icon(
                        isVisible ? Icons.visibility : Icons.visibility_off,
                        color: const Color.fromARGB(255, 185, 185, 185),
                      ),
                    ),
                    hintText: "Password",
                    hintStyle:
                        Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: const Color.fromARGB(255, 121, 121, 121),
                              fontSize: 18 / textScale,
                            ),
                  ),
                ),
                SizedBox(height: sh * 0.01),

                // ✅ Remember + Forgot password
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.crop_square_outlined,
                          color: Color.fromARGB(255, 132, 132, 132),
                          size: 25,
                        ),
                        SizedBox(width: sw * 0.02),
                        Text(
                          "Remember Me",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall!
                              .copyWith(
                                color:
                                    const Color.fromARGB(255, 156, 156, 156),
                                fontSize: 17 / textScale,
                              ),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ForgetPasswordScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Forgot Password ?",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(
                              color: const Color.fromARGB(255, 160, 160, 160),
                              fontSize: 17 / textScale,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: sh * 0.03),

                // ✅ Login Button
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => const MainScreen()),
                      (route) => false,
                    );
                  },
                  child: Container(
                    height: sh * 0.065,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(sw * 0.02),
                    ),
                    child: Center(
                      child: Text(
                        "Log In",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(
                              color: Colors.black,
                              fontSize: 22 / textScale,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: sh * 0.025),

                // ✅ Or
                Center(
                  child: Text(
                    "Or",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: const Color.fromARGB(255, 154, 154, 154),
                          fontSize: 18 / textScale,
                        ),
                  ),
                ),
                SizedBox(height: sh * 0.02),

                // ✅ Google Button
                Container(
                  height: sh * 0.065,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sw * 0.02),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        "assets/google_logo.png",
                        height: sh * 0.035,
                        width: sw * 0.07,
                      ),
                      SizedBox(width: sw * 0.03),
                      Text(
                        "Continue with Google",
                        style:
                            Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  color: Colors.black,
                                  fontSize: 20 / textScale,
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sh * 0.03),

                // ✅ Sign up row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .copyWith(
                            color: const Color.fromARGB(255, 154, 154, 154),
                            fontSize: 18 / textScale,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const Signupscreen()));
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 18 / textScale, color: Colors.white)
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


