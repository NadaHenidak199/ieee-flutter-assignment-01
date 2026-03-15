import 'package:flutter/material.dart';
import 'package:task1/widgets/details_row.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: const ProfileCard());
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 243, 232, 247),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 158, 126, 173),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/profile.jpeg",
                        width: 100,
                        height: 100,
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Nada Hendiak",
                    style: TextStyle(
                      fontSize: 20,
                      color: const Color(0xfff5e1fb),
                    ),
                  ),

                  Text(
                    "Flutter developer",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 103, 80, 112),
                    ),
                  ),
                ],
              ),
            ),

            DetailsRow(
              title: "Personal Information",
              description: "Make changes to your account",
              icon: Icons.person,
            ),

            DetailsRow(
              title: "Medical Information",
              description: "Make changes to your account",
              icon: Icons.medical_information,
            ),

            DetailsRow(
              title: "Privacy Control",
              description: "Make changes to your account",
              icon: Icons.privacy_tip,
            ),

            Spacer(),

            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  
                  backgroundColor: Color(0xff8b6b9b),
                ),
                child: Text(
                  "Logout",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 241, 254),
                    fontSize: 17,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,)
          ],
        ),
      ),
    );
  }
}
