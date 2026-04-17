import 'package:flutter/material.dart';
import '../models/story.dart'; // Import model
import 'detail_screen.dart';   // Import để dùng MaterialPageRoute

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Story> dsTruyen = [
      Story(ten: "Thám Tử Conan", chuong: "Chương 100: Vụ án mạng."),
      Story(ten: "Doraemon", chuong: "Chương 50: Bảo bối mới."),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Thư Viện Truyện"), backgroundColor: Colors.amber),
      body: ListView.builder(
        itemCount: dsTruyen.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(dsTruyen[index].ten),
            onTap: () {
              // CÁCH 2: Dùng Named Route
              Navigator.pushNamed(context, '/detail', arguments: dsTruyen[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // CÁCH 1: Dùng MaterialPageRoute
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(story: Story(ten: "Truyện Lạ", chuong: "Nội dung...")),
            ),
          );
        },
        child: const Icon(Icons.shuffle),
      ),
    );
  }
}