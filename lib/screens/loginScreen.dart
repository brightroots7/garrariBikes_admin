import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garrari_bicycle_admin/constants/appcolors.dart';
import 'package:garrari_bicycle_admin/constants/customButton.dart';
import 'package:google_fonts/google_fonts.dart';

import '../bloc/login/login_bloc.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  bool isOrdersManager = false;
  bool isPasswordVisible = false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (_) => LoginBloc(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/loginBackground.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(

                children: [
                  SizedBox(height: height * 0.15),
                  Image.asset("assets/images/garraiBicycle.png", height: 152),
                  SizedBox(height: height * 0.08),
                  Container(width: width*0.5,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(28.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Email",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                              hintText: 'xyz@gmail.com',
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                          Text(
                            "Password",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: height * 0.01),
                          TextFormField(
                            controller: passwordController,
                            obscureText: !isPasswordVisible,
                            decoration: InputDecoration(
                              hintText: 'Enter password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isPasswordVisible = !isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Checkbox(
                                    value: isOrdersManager,
                                    onChanged: (value) {
                                      setState(() {
                                        isOrdersManager = value ?? false;
                                      });
                                    },
                                  ),
                                  Text(
                                    'Select if you are an Orders Manager.',
                                    style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.black),
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                },
                                child: Text(
                                  'Forgot password?',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: height * 0.02),
                          CustomButton(
                            textPadding: EdgeInsets.symmetric(vertical: 4),
                            width: width*0.5,
                            backgroundColor: Appcolors.yellow,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            textColor: Colors.black,
                            text: 'Login',
                            onPressed: () {
                              Navigator.pushNamed(context, '/home');
                            },
                          ),
                          SizedBox(height: height * 0.02),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
