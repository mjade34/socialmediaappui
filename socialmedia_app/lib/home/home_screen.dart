import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class Post {
  final String username;
  final String imageUrl;
  final String caption;

  const Post({required this.username, required this.imageUrl, required this.caption});
}

class SocialFeedScreen extends StatelessWidget {
  const SocialFeedScreen({super.key});



  // Listahan ng Posts
  final List<Post> posts = const [
    Post(
      username: 'Taylor Swift',
      imageUrl: 'https://i.imgur.com/ZlxeohW.jpg',
      caption: 'Eras Tour memories! ✨',
    ),
    Post(
      username: 'Bruno Mars',
      imageUrl: 'https://i.imgur.com/lgvnF09.jpg',
      caption: '24K Magic in the air!',
    ),
    Post(
      username: 'Cup of Joe',
      imageUrl: 'https://i.imgur.com/Nrvikuz.jpg',
      caption: 'Sana\'y tayong dalawa sa huli.',
    ),
    Post(
      username: 'Justin Bieber',
      imageUrl: 'https://i.imgur.com/F3LiaOw.jpg',
      caption: 'Peaches out in Georgia. 🍑',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.add_circle_outline, color: Colors.black, size: 30),
          onPressed: () => print('Story button tapped!'),
        ),
        title: const Text(
          'INSTANT',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple),
        ),
        centerTitle: true,
      ),

      // Pinalitan ang body para direkta nang ipakita ang ListView ng mga Posts.
      body: ListView.builder(
        // Ang itemCount ay base na lang sa bilang ng posts.
        itemCount: posts.length,
        itemBuilder: (context, index) {
          // Ang bawat item ay isang PostCard na lang.
          final post = posts[index];
          return PostCard(
            key: ValueKey('post_card_$index'),
            username: post.username,
            imageUrl: post.imageUrl,
            caption: post.caption,
          );
        },
      ),
    );
  }
}


