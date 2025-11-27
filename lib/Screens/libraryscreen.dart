import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class libraryscreen extends StatefulWidget {
  const libraryscreen({super.key});

  @override
  State<libraryscreen> createState() => _libraryscreenState();
}

class _libraryscreenState extends State<libraryscreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF52534E), Color(0xFF272725), Color(0xFF121212)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 50.0, left: 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stack: Image + Back Icon
                Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 266,
                        width: 233,
                        child: Image.asset(
                          "assets/images/ed.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 4,
                      child: Icon(
                        Icons.arrow_back,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Text below the image
                Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: Text(
                    "Tune in to Top Tracks from Imagine Dragons, Alan Walker and many more",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                      fontSize: 15,
                    ),
                  ),
                ),

                SizedBox(height: 12.5),

                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Row(
                    children: [
                      Container(
                        height: 26,
                        width: 26,
                        child: Image.asset("assets/images/greenlogo.png"),
                      ),

                      SizedBox(width: 4),

                      Text(
                        "Spotify",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          letterSpacing: -1,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 12.5),

                Text(
                  "191,165 likes . 3h 45min",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: 11),

                Container(
                  height: 60,
                  width: 380,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 28,
                        width: 28,
                        child: Image.asset("assets/images/heart.png"),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 140.0),
                        child: Icon(
                          Icons.more_vert,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),
                      Image.asset("assets/images/play.png"),
                    ],
                  ),
                ),

                SizedBox(height: 11),

                miniplayer(
                  imagepath: "assets/images/be.png",
                  title: "ALONE",
                  subtitle: "Alan Walker",
                ),

                SizedBox(height: 25),

                miniplayer(
                  imagepath: "assets/images/letme.png",
                  title: "Love You",
                  subtitle: "Justin Bieber",
                ),

                SizedBox(height: 25),

                miniplayer(
                  imagepath: "assets/images/ignite.png",
                  title: "Ignite",
                  subtitle: "Alan Walker",
                ),

                SizedBox(height: 25),

                miniplayer(
                  imagepath: "assets/images/takitaki.png",
                  title: "Taki Taki",
                  subtitle: "DJ Snake",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class miniplayer extends StatelessWidget {
  final String imagepath;
  final String title;
  final String subtitle;

  const miniplayer({
    required this.imagepath,
    required this.title,
    required this.subtitle,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: Container(
        width: 373,
        height: 64.72,
        // color: const Color.fromARGB(255, 54, 54, 54),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 64.72,
              width: 62.08,

              child: Image.asset(imagepath, fit: BoxFit.cover),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 90.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 70.0),
                    child: Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Montserrat",
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [
                      Container(
                        height: 15,
                        width: 40,
                        color: Colors.white,
                        child: Text(
                          "LYRICS",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Montserrat",
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Montserrat",
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Icon(Icons.more_vert, size: 35, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
