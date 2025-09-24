import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyWidgetTruyenDuLieu extends StatefulWidget{
  //Dữ liệu cần có khi tạo (gọi) class
  final int value;
  //Hàm khởi tạo
  const MyWidgetTruyenDuLieu({super.key, required this.value});

  @override
  State<MyWidgetTruyenDuLieu> createState() => _MyWidgetTruyenDuLieu();
}

//Tự scroll khi dài quá phần chứa
class _MyWidgetTruyenDuLieu extends State<MyWidgetTruyenDuLieu> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Truyền dữ liệu khi điều hướng"),
          backgroundColor: Colors.cyan,
        ),
        body: Center(child: Text("Dữ liệu đã truyền: ${widget.value}")),
      ),
    );
  }
}