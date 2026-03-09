import 'package:flutter/material.dart';

class FavoriteTab extends StatelessWidget {

  final List<Map<String, dynamic>> favoriteBooks = [
    {
      "title": "Atomic Habits",
      "author": "James Clear",
      "rating": "4.8"
    },
    {
      "title": "Deep Work",
      "author": "Cal Newport",
      "rating": "4.7"
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFF1F8F4),

      appBar: AppBar(
        backgroundColor: Color(0xFF1B5E20),
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, color: Colors.white),
            SizedBox(width: 8),
            Text(
              "Favorite Books",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: ListView.builder(

          itemCount: favoriteBooks.length,

          itemBuilder: (context, index) {

            final book = favoriteBooks[index];

            return Container(
              margin: EdgeInsets.only(bottom: 16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0,5),
                  )
                ],
              ),

              child: ListTile(

                contentPadding: EdgeInsets.all(12),

                leading: Container(
                  width: 50,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.auto_stories,
                    color: Color(0xFF2E7D32),
                    size: 28,
                  ),
                ),

                title: Text(
                  book["title"],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(book["author"]),

                    SizedBox(height: 4),

                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 18
                        ),

                        SizedBox(width: 4),

                        Text(book["rating"]),
                      ],
                    ),

                  ],
                ),

                trailing: Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),
              ),
            );

          },
        ),
      ),
    );
  }
}