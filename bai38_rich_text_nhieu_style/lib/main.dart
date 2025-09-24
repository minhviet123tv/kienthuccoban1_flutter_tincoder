import 'package:flutter/material.dart';
/*
rich text: Văn bản phong phú, chứa nhiều kiểu text bên trong TextSpan
Text() - thường: Chỉ chứa một kiểu text
 */
void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyWidget(),
      ),
    ),
  ));
}

//Tạo widget là text (RichText)
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //RichText: Văn bản phong phú, bên trong có TextSpan chứa nhiều đoạn text với style khác nhau nối với nhau
    return Center(
      child: RichText(
        text: TextSpan(
          //mảng text span
            children: const <TextSpan>[
              TextSpan(text: "Hello ", style: TextStyle(fontSize: 20, color: Colors.red)),
              TextSpan(text: 'bold ' , style: TextStyle(fontSize: 30, color: Colors.green, fontWeight: FontWeight.bold)),
              TextSpan(text: 'world!!!', style: TextStyle(fontSize: 25, color: Colors.blue))
            ],
            style: DefaultTextStyle.of(context).style
        ),
      ),
    );
  }

}

