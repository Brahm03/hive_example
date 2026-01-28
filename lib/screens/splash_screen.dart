import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liny_app/constants/colors/app_colors.dart';
import 'package:liny_app/constants/gen/assets.gen.dart';
import 'package:liny_app/screens/subscription_page.dart';
import 'package:url_launcher/url_launcher.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void linkOpen() async {
    if (await canLaunchUrl(Uri.parse('https://www.apple.com/'))) {
      launchUrl(Uri.parse('https://www.apple.com/'));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Can not open the link'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 7,
            child: Center(
              child: FadeIn(
                duration: Duration(seconds: 1),
                child: Hero(
                  tag: 'liny',
                  child: SvgPicture.asset(Assets.icons.logo),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: AppColors.darkPurple,
              child: Column(
                children: [
                  SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      'Log in with Linear',
                      style: GoogleFonts.ibmPlexSans(
                        fontSize: 19,
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SubscriptionPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.purple.withAlpha(50),
                    ),
                    child: Text(
                      'Sign up',
                      style: GoogleFonts.ibmPlexSans(
                        fontSize: 19,
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  InkWell(
                    onTap: () {
                      linkOpen();
                    },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'By getting started you agree with \n',
                          ),
                          TextSpan(
                            text: 'Privacy',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Terms',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
