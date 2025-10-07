import 'package:flutter/material.dart';
import 'package:flutter_application_1/loginscreen.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    double sh = MediaQuery.of(context).size.height;
    double sw = MediaQuery.of(context).size.width;
    double textScale = MediaQuery.of(context).textScaleFactor;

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
                Center(
                  child: Image.asset(
                    "assets/project_logo.png",
                    height: sh * 0.18,
                    width: sw * 0.5,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: sh * 0.02),

                Text(
                  "Sign Up",
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontSize: 45 / textScale,
                        color: const Color.fromARGB(255, 194, 194, 194),
                      ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: const Color.fromARGB(255, 155, 155, 155),
                            fontSize: 18 / textScale,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const LoginPage()));
                      },
                      child: Text(
                        "Login",
                        style:
                            Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  color: Colors.blue,
                                  fontSize: 18 / textScale,
                                ),
                      ),
                    ),
                  ],
                ),
               // SizedBox(height: sh * 0.08),

                // Email Field
                TextField(
                  cursorHeight: sh * 0.035,
                  style: TextStyle(fontSize: 20 / textScale, color: Colors.white),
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
                              color: const Color.fromARGB(255, 121, 121, 121),
                              fontSize: 18 / textScale,
                            ),
                  ),
                ),
                SizedBox(height: sh * 0.02),

                // Username Field
                TextField(
                  cursorHeight: sh * 0.035,
                  style: TextStyle(fontSize: 20 / textScale, color: Colors.white),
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
                      Icons.person,
                      color: Color.fromARGB(255, 185, 185, 185),
                    ),
                    hintText: "Username",
                    hintStyle:
                        Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: const Color.fromARGB(255, 121, 121, 121),
                              fontSize: 18 / textScale,
                            ),
                  ),
                ),
                SizedBox(height: sh * 0.02),

                // Phone Field
                TextField(
                  keyboardType: TextInputType.phone,
                  cursorHeight: sh * 0.035,
                  style: TextStyle(fontSize: 20 / textScale, color: Colors.white),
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
                      Icons.phone,
                      color: Color.fromARGB(255, 185, 185, 185),
                    ),
                    hintText: "Phone Number",
                    hintStyle:
                        Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: const Color.fromARGB(255, 121, 121, 121),
                              fontSize: 18 / textScale,
                            ),
                  ),
                ),
                SizedBox(height: sh * 0.02),

                // Password Field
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
                SizedBox(height: sh * 0.02),

                // Confirm Password Field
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
                    hintText: "Confirm Password",
                    hintStyle:
                        Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: const Color.fromARGB(255, 121, 121, 121),
                              fontSize: 18 / textScale,
                            ),
                  ),
                ),
                SizedBox(height: sh * 0.01),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Must contain a number and least of 6 characters",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(
                              color: const Color.fromARGB(255, 121, 121, 121),
                              fontSize: 15 / textScale,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: sh * 0.03),

                // Register Button
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => const LoginPage()),
                      (route) => false,
                    );
                  },
                  child: Container(
                    height: sh * 0.065,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(sw * 0.02),
                    ),
                    child: Center(
                      child: Text(
                        "Register",
                        style:
                            Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  color: Colors.black,
                                  fontSize: 22 / textScale,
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
