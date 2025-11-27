import 'package:flutter/material.dart';

class homescreen extends StatelessWidget {
  final VoidCallback openDrawer;

  const homescreen({super.key, required this.openDrawer});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: openDrawer,
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text("K"),
                    ),
                  ),

                  SizedBox(width: 8),

                  Container(
                    height: 44,
                    width: 65,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(29),
                      ),
                      color: Colors.green,
                      child: Center(
                        child: Text(
                          "All",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Container(
                    height: 44,
                    width: 97,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(29),
                      ),
                      color: const Color.fromARGB(255, 49, 46, 46),
                      child: Center(
                        child: Text(
                          "Music",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Container(
                    height: 44,
                    width: 100,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(29),
                      ),
                      color: const Color.fromARGB(255, 49, 46, 46),
                      child: Center(
                        child: Text(
                          "Podcasts",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 14),

              Text(
                "Popular albums and singles",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 235,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    albumCard(
                      title: "STAY",
                      imagePath: "assets/images/Justin Bieber.png",
                      subtitle: "Justin Bieber",
                    ),

                    SizedBox(width: 14),

                    albumCard(
                      title: "Believer",
                      imagePath: "assets/images/believer.png",
                      subtitle: "Imagine Dragons",
                    ),

                    SizedBox(width: 14),

                    albumCard(
                      title: "Harley’s in Hawaii",
                      imagePath: "assets/images/Harley in hawaii.png",
                      subtitle: "Katy Perry",
                    ),

                    SizedBox(width: 14),

                    albumCard(
                      title: "Ed sheeran,Big Sean",
                      imagePath: "assets/images/i4.png",
                      subtitle: "Juice WRLD, Post Malone",
                    ),

                    SizedBox(width: 14),

                    albumCard(
                      title: "Mitski, Tame Impala",
                      imagePath: "assets/images/i5.png",
                      subtitle: "Glass Animals",
                    ),
                  ],
                ),
              ),

              SizedBox(height: 7),

              Text(
                "Popular artists",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    artist(imagepath: "assets/images/E9.png", title: "Beyonce"),
                    SizedBox(width: 8),
                    artist(imagepath: "assets/images/E8.png", title: "Usher"),
                    SizedBox(width: 8),
                    artist(imagepath: "assets/images/E7.png", title: "Charlie Puth"),
                    SizedBox(width: 8),
                    artist(imagepath: "assets/images/E5.png", title: "Diana Ross"),
                    SizedBox(width: 8),
                    artist(imagepath: "assets/images/E4.png", title: "Cardi B"),
                  ],
                ),
              ),

              SizedBox(height: 7),

              Text(
                "Popular Radio",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    radio(
                      centerImage: "assets/images/Ed Sheeran.png",
                      leftImage: "assets/images/E5.png",
                      rightImage: "assets/images/E7.png",
                      title: "Ed Sheeran, Believer",
                      bgcolor: Color(0xFFECB447),
                    ),
                    SizedBox(width: 35),
                    radio(
                      centerImage: "assets/images/E8.png",
                      leftImage: "assets/images/E9.png",
                      rightImage: "assets/images/Ed Sheeran.png",
                      title: "Justin Bieber, Love",
                      bgcolor: Color(0xFFEF7D32),
                    ),
                    SizedBox(width: 35),
                    radio(
                      centerImage: "assets/images/Justin Bieber.png",
                      leftImage: "assets/images/E4.png",
                      rightImage: "assets/images/E8.png",
                      title: "Justin Bieber, Love",
                      bgcolor: Color(0xFF7DF0DA),
                    ),
                    SizedBox(width: 35),
                    radio(
                      centerImage: "assets/images/E9.png",
                      leftImage: "assets/images/E5.png",
                      rightImage: "assets/images/E7.png",
                      title: "Justin Bieber, Love",
                      bgcolor: Color(0xFFD89EF5),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 7),

              Text(
                "Made For Kuldeepsinh",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(
                    5,
                    (index) => Row(
                      children: [
                        dailymix(
                          imagepath: "assets/images/arii.png",
                          titleBgColor: Colors.purpleAccent,
                          numberBgColor: Colors.purpleAccent,
                          dailynumber: "0${index + 1}",
                          title: "Love",
                        ),
                        SizedBox(width: 35),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class albumCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final String subtitle;

  const albumCard({
    required this.title,
    required this.imagePath,
    required this.subtitle,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 12),
      //     clipBehavior: Clip.hardEdge,
      //      decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(8),
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Image.asset(imagePath, height: 170, width: 170, fit: BoxFit.cover),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 17,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Color(0xFFA8A8A8),
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class artist extends StatelessWidget {
  final String imagepath;
  final String title;

  const artist({required this.imagepath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          // CircleAvatar(radius: 70,),
          ClipOval(
            child: Image.asset(
              imagepath,
              height: 160, // 👈 Circle size
              width: 160,
              fit: BoxFit.cover, // 👈 Image will fill the entire circle
            ),
          ),

          // const SizedBox(height: 3,),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class radio extends StatelessWidget {
  final String centerImage;
  final String leftImage;
  final String rightImage;
  final String title;
  final Color bgcolor;

  const radio({
    required this.centerImage,
    required this.leftImage,
    required this.rightImage,
    required this.title,
    required this.bgcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
              color: bgcolor,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Stack(
              children: [
                // Logo (top-left)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Image.asset(
                    "assets/images/whitelogo.png",
                    height: 20,
                    width: 20,
                  ),
                ),

                // RADIO text (top-right)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Text(
                    "RADIO",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Center avatars with overlap
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 100, // Enough space to overlap
                    height: 60,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          top: 15,
                          left: -20,
                          child: ClipOval(
                            child: Image.asset(
                              leftImage,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        Positioned(
                          top: 13,
                          left: 75,
                          child: ClipOval(
                            child: Image.asset(
                              rightImage,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 15,
                          child: ClipOval(
                            child: Image.asset(
                              centerImage,
                              width: 75,
                              height: 75,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Ed Sheeran Radio",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class dailymix extends StatelessWidget {
  final String imagepath;
  final Color titleBgColor; // for "Daily Mix"
  final Color numberBgColor; // for "01", "02", etc.

  final String dailynumber;
  final String title;

  const dailymix({
    required this.imagepath,
    required this.titleBgColor,
    required this.numberBgColor,

    required this.dailynumber,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              // Background Image
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  imagepath,
                  height: 150,
                  width: 150,
                  fit: BoxFit.cover,
                ),
              ),

              // Spotify Logo - Top Left
              Positioned(
                top: 8,
                left: 8,
                child: Image.asset(
                  "assets/images/whitelogo.png",
                  height: 22,
                  width: 22,
                ),
              ),

              // Daily Mix (left) + Number (right) - Bottom
              Positioned(
                bottom: 8,
                left: 8,
                right: 8, // ❗ Required for spaceBetween to work
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Daily Mix
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: titleBgColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: const Text(
                        "Daily Mix",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    // Mix Number
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: numberBgColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Text(
                        dailynumber,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Title below image
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
