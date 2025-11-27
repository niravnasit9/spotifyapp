import 'dart:math';

import 'package:flutter/material.dart';
import 'package:spotifyapp/Screens/startupscreen.dart';

class premiumscreen extends StatefulWidget {
  const premiumscreen({super.key});

  @override
  State<premiumscreen> createState() => _premiumscreenState();
}

class _premiumscreenState extends State<premiumscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(1212),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 325,
                width: MediaQuery.of(context).size.height,

                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => startupscreen()),
                    );
                  },
                  child: Image.asset(
                    "assets/images/spotify.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 6),

              Row(
                children: [
                  Container(
                    height: 47,
                    width: 47,

                    child: Image.asset("assets/images/whitelogo.png"),
                  ),

                  Text(
                    "Premium",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 5),

              Text(
                "Get more out of your Music",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 24.0),
                child: Text(
                  "with Premium Individual.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                "You can't upgrade to Premium  int the app.We know,it's not ideal.",
                style: TextStyle(color: Colors.grey, fontSize: 12.5),
              ),

              Padding(
                padding: const EdgeInsets.only(right: 8.0, top: 29),
                child: Container(
                  height: 390,
                  width: MediaQuery.of(context).size.width,

                  decoration: BoxDecoration(
                    color: Color(0xFF121212),
                    borderRadius: BorderRadius.circular(11),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 17,
                          vertical: 14,
                        ),
                        child: Text(
                          "Why join Premium?",
                          style: TextStyle(color: Colors.white, fontSize: 27),
                        ),
                      ),

                      Divider(
                        color: Colors.white24, // halka white color
                        thickness: 1, // patli line
                        height: 20, // top & bottom spacing
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.volume_off_outlined,
                                  color: Colors.white,
                                  size: 27,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  "Ad-free music listening",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 18),

                            Row(
                              children: [
                                Icon(
                                  Icons.download_outlined,
                                  color: Colors.white,
                                  size: 27,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  "Download to listen offline",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 18),

                            Row(
                              children: [
                                Icon(
                                  Icons.shuffle_outlined,
                                  color: Colors.white,
                                  size: 27,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  "Play songs in any order",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 18),

                            Row(
                              children: [
                                Icon(
                                  Icons.headphones_outlined,
                                  color: Colors.white,
                                  size: 27,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  "High audio quality",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 18),

                            Row(
                              children: [
                                Icon(
                                  Icons.group_outlined,
                                  color: Colors.white,
                                  size: 27,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  "Listen with friends in real time",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 18),

                            Row(
                              children: [
                                Icon(
                                  Icons.playlist_add_outlined,
                                  color: Colors.white,
                                  size: 27,
                                ),

                                SizedBox(width: 12),

                                Text(
                                  "Organize listening queue",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 17),

              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  "Available plans",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 27,
                  ),
                ),
              ),

              SizedBox(height: 17),

              plans(
                color: Color(0xFFF4C7D9),
                title: "Individual",
                offers: [
                  "1 Premium account",
                  "Cancle anytime",
                  "Subscribe or one-time payment",
                ],
              ),

              SizedBox(height: 17),

              plans(
                color: Color(0xFFB6C7E3),
                title: "Family",
                offers: [
                  "Up to 6 Premium accounts",
                  "Control content marked as explicit",
                  "Cancle anytime",
                  "Subscribe or one-time payment",
                ],
              ),

              SizedBox(height: 17),

              plans(
                color: Color(0xFFFAD77B),
                title: "Duo",
                offers: [
                  "2 Premium accounts",
                  "Cancle anytime",
                  "Subscribe or one-time payment",
                ],
              ),

              SizedBox(height: 17),

              plans(
                color: Color(0xFFD2BFE6),
                title: "Student",
                offers: [
                  "1 verified Premium account",
                  "Discount for eligible students",
                  "Cancle anytime",
                  "Subscribe or one-time payment",
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class plans extends StatelessWidget {
  final Color color;
  final String title;
  final List<String> offers;

  const plans({required this.color, required this.title, required this.offers});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        height: 320,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Color(0xFF121212), // Deep dark grey (Spotify card style)

          borderRadius: BorderRadius.circular(11),
        ),

        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                height: 40,
                width: 140,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(11),
                  ),
                  color: color,
                ),

                child: Center(
                  child: Text(
                    "2 months offer",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 6),

            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.only(left: 17.0, top: 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,

                          child: Image.asset("assets/images/whitelogo.png"),
                        ),

                        SizedBox(width: 4),

                        Text(
                          "Premium",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    Text(
                      title,
                      style: TextStyle(
                        color: color,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 11),

                    ...offers.map(
                      (point) => Row(
                        children: [
                          Text("• ", style: TextStyle(color: Colors.white)),

                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              point,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 29),

                    Center(
                      child: Text(
                        "You can't upgrade to Premium  int the app.We know,it's not ideal.",
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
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
