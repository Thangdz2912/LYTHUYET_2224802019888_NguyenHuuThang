import 'package:flutter/material.dart';
import '../models/story.dart';

class DetailScreen extends StatelessWidget {
  final Story? story; // Nhận qua constructor

  const DetailScreen({super.key, this.story});

  @override
  Widget build(BuildContext context) {
    // Nhận qua arguments
    final Story? args = ModalRoute.of(context)?.settings.arguments as Story?;

    final hienThiTen = story?.ten ?? args?.ten ?? "Chưa có tên";
    final hienThiNoiDung = story?.chuong ?? args?.chuong ?? "Chưa có nội dung";

    return Scaffold(
      appBar: AppBar(title: Text(hienThiTen)),
      body: Center(
        child: Text(hienThiNoiDung, style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}