import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 15,
      children: [
        Row(
          mainAxisAlignment: .center,
          children: [
            SizedBox(
              width: 90,
              child: Divider(thickness: 0.9, color: Color(0xff616161)),
            ),
            Text(
              " Or continue with ",
              style: TextStyle(color: Color(0xFFFC67C4E)),
            ),
            SizedBox(
              width: 90,
              child: Divider(thickness: 0.9, color: Color(0xff616161)),
            ),
          ],
        ),
        Row(
          spacing: 18,
          mainAxisAlignment: .center,
          children: [
            Image.asset("assets/google.png"),
            Image.asset("assets/apple.png"),
            Image.asset("assets/facebook.png"),
          ],
        ),
      ],
    );
  }
}
