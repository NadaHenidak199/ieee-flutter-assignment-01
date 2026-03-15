import 'package:flutter/material.dart';

class DetailsRow extends StatelessWidget {
  final String title, description;
  final IconData icon;
  const DetailsRow({
    super.key,
    required this.description,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 248, 243, 252),
          borderRadius: BorderRadius.circular(8),
        ),
        width: double.infinity,
        height: 80,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Row(
            children: [
              Icon(
                icon,
                size: 24,
                color: const Color.fromARGB(255, 103, 80, 112),
              ),
              SizedBox(width: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                //8b6b9b
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff8b6b9b),
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: const Color(0xffe4cce8),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward,
                size: 20,
                color: const Color.fromARGB(255, 103, 80, 112),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
