import 'package:flutter/material.dart';

import 'HomeScreen.dart';
class homescreen extends StatelessWidget
{
  homescreen({super.key});
  static const String routename = '/';

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(

      body:
      Container(
        color: Colors.black,
        child: Stack(
          children:
          [
            Positioned.fill(
              child: Image.asset(
                "assets/background.png",
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 20,
              top: MediaQuery.of(context).size.height * 0.3,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: Text(
                  "Explore\nThe\nUniverse",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 50,
              left: 20,
              right: 20,
              child: ElevatedButton(
                onPressed: ()
                {
                  Navigator.pushNamed(context, PlanetExploringScreen.routename);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                  [
                    Text(
                      "Explore",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    Icon(
                      Icons.arrow_right_alt,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
