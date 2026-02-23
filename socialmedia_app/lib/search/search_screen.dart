import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent, // lightblue na background para sa search bar
        elevation: 1,
        title: TextField(
          autofocus: true, // Awtomatikong magfo-focus sa search bar paglipat sa screen
          decoration: InputDecoration(
            hintText: 'Search...', // Placeholder text
            border: InputBorder.none,
            icon: Icon(Icons.search),
          ),
          onSubmitted: (String value) {
            // Ito ay tatawagin kapag pinindot ang 'enter' o 'search' sa keyboard
            print('User searched for: $value');
          },
        ),
      ),
      // --- WAKAS NG PAGBABAGO ---
      body: Center(
        child: Text('Search results will appear here.'),
      ),
    );
  }
}
