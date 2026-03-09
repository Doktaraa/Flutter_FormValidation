import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFF1F8F4),

      body: Column(
        children: [

          /// HEADER
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: 60, bottom: 30),

            decoration: BoxDecoration(
              color: Color(0xFF1B5E20),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),

            child: Column(
              children: [

                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Color(0xFF1B5E20),
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  "Dwi Okta",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "BookVerse User",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

              ],
            ),
          ),

          SizedBox(height: 30),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),

            child: Column(
              children: [

                /// EMAIL CARD
                buildProfileCard(
                  icon: Icons.email,
                  title: "Email",
                  subtitle: "user@email.com",
                ),

                SizedBox(height: 15),

                /// FAVORITE CARD
                buildProfileCard(
                  icon: Icons.favorite,
                  title: "Favorite Books",
                  subtitle: "2 Books",
                ),

                SizedBox(height: 30),

                /// LOGOUT BUTTON
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(

                    onPressed: () {},

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    icon: Icon(Icons.logout),
                    label: Text(
                      "Logout",
                      style: TextStyle(fontSize: 16),
                    ),

                  ),
                )

              ],
            ),
          )

        ],
      ),
    );
  }

  Widget buildProfileCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {

    return Container(
      padding: EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          )
        ],
      ),

      child: Row(
        children: [

          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFFE8F5E9),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Color(0xFF2E7D32)),
          ),

          SizedBox(width: 15),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(subtitle),

            ],
          )

        ],
      ),
    );
  }
}