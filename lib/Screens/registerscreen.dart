import 'package:flutter/material.dart';
import 'package:spotifyapp/Screens/mainscreen.dart';

class registerscreen extends StatefulWidget {
  const registerscreen({super.key});

  @override
  State<registerscreen> createState() => _registerscreenState();
}

class _registerscreenState extends State<registerscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(1212),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.25),
          Center(
            child: Container(
              height: MediaQuery.of(context).size.width * 0.3,
              width: MediaQuery.of(context).size.width * 0.3,

              child: Image.asset(
                'assets/images/whitelogo.png',
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.04),

          Column(
            children: [
              Center(
                child: Text(
                  "Millons of songs",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.08,

                    letterSpacing: -1,
                  ),
                ),
              ),
              Text(
                "Free on Spotify.",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.width * 0.077,

                  letterSpacing: -1,
                ),
              ),
            ],
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.043),

          Container(
            height: MediaQuery.of(context).size.height * 0.075,
            width: MediaQuery.of(context).size.width * 0.95,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              color: const Color.fromARGB(255, 82, 190, 86),

              child: Center(
                child: Text(
                  "Sign up free",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.0575,
                  ),
                ),
              ),
            ),
          ),

          Container(
            height: MediaQuery.of(context).size.height * 0.075,
            width: MediaQuery.of(context).size.width * 0.95,

            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),

              color: Color(1212),

              child: Center(
                child: Row(
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width * 0.025),

                    Icon(
                      Icons.phone_android_outlined,
                      color: Colors.white,
                      size: MediaQuery.of(context).size.width * 0.0875,
                    ),

                    SizedBox(width: MediaQuery.of(context).size.width * 0.0575),

                    Text(
                      "Continue with phone number",
                      style: TextStyle(
                        letterSpacing: -1,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.055,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.00625),

          Container(
            height: MediaQuery.of(context).size.height * 0.075,
            width: MediaQuery.of(context).size.width * 0.95,

            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),

              color: Color(1212),

              child: Center(
                child: Row(
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width * 0.025),

                    Image.asset('assets/images/Google.png'),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.15),

                    Text(
                      "Continue with Google",
                      style: TextStyle(
                        letterSpacing: -1,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.055,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.00625),

          Container(
            height: MediaQuery.of(context).size.height * 0.075,
            width: MediaQuery.of(context).size.width * 0.95,

            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),

              color: Color(1212),

              child: Center(
                child: Row(
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width * 0.025),

                    Image.asset('assets/images/Facebook.png'),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.11),

                    Text(
                      "Continue with facebook",
                      style: TextStyle(
                        letterSpacing: -1,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.0575,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.00875),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MainScreen()),
              );
            },
            child: Text(
              "Log in",
              style: TextStyle(
                color: Colors.white,
                fontSize: MediaQuery.of(context).size.width * 0.0525,

                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(backgroundColor: Color(1212)),
          ),
        ],
      ),
    );
  }
}
