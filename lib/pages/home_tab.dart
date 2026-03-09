import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  @override
  _HomeTabState createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {

  List books = [
    "Atomic Habits",
    "Rich Dad Poor Dad",
    "Deep Work",
    "The Psychology of Money",
    "Think and Grow Rich",
    "The 7 Habits"
  ];

  String search = "";

  @override
  Widget build(BuildContext context) {

    List filtered = books.where((book){
      return book.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Scaffold(

      body: Column(
        children: [

          /// HEADER MODERN
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20,50,20,30),

            decoration: BoxDecoration(
              color: Color(0xFF1B5E20),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "Hello, Okta 👋",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  "Find Your Favorite Book",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                /// SEARCH BAR
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search books...",
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(14),
                    ),

                    onChanged: (value){
                      setState(() {
                        search = value;
                      });
                    },
                  ),
                ),

              ],
            ),
          ),

          SizedBox(height: 10),

          /// LIST BUKU
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: filtered.length,

              itemBuilder: (context,index){

                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: ListTile(

                    leading: CircleAvatar(
                      backgroundColor: Color(0xFF1B5E20),
                      child: Icon(
                        Icons.menu_book,
                        color: Colors.white,
                      ),
                    ),

                    title: Text(filtered[index]),

                    subtitle: Text("Recommended Book"),

                    trailing: Icon(
                      Icons.favorite_border,
                      color: Colors.red,
                    ),

                  ),
                );

              },
            ),
          )

        ],
      ),
    );
  }
}