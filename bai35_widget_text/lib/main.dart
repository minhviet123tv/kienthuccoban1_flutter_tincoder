
import 'package:bai35_widget_text/string.dart';
import 'package:flutter/material.dart';
/*
Bài 35: Widget Text
 */
void main() {
  runApp(MaterialApp(

    theme: ThemeData(
      fontFamily: 'JetBrainsMono' //font cho cả app (còn widget nào dùng font text khác thì tự set)
    ),

    home: SafeArea(
      child: Scaffold(

        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Tự học flutter 1"),
        ),

        body: MyWidget1(),

      ),
    ),

    debugShowCheckedModeBanner: false, //(Xoá nhãn debug)
  ));
}

//I. Xây dựng giao diện dạng 1: Tự custom widget bằng StatelessWidget (tĩnh)
class MyWidget1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //Văn bản tĩnh không thay đổi => khai báo const trước widget | Có thể tạo string.dart rồi tạo const String và có thể gọi ở bất cứ đâu (cần import string.dart)
    return const Text(

      noiDungText,
      textAlign: TextAlign.justify, //justify: căn đều 2 bên
      textDirection: TextDirection.ltr, //hướng: left to right
      maxLines: 3, //Tối đa bao nhiêu dòng (sẽ ẩn bớt nếu dài hơn)
      overflow: TextOverflow.ellipsis, //ellipsis: hiện chấm chấm ở cuối, clip: khung bao text, fade: làm mờ chân text dòng cuối, visible: tràn ra khung chứa
      textScaleFactor: 1.0, //scale (phóng to) chữ

      style: TextStyle(
        color: Colors.pink, //Màu có thể truyền RGB: Color.fromARGB
        backgroundColor: Colors.amberAccent,
        fontSize: 15, //Cỡ chữ, đơn vị pixel
        // fontWeight: FontWeight.w700, //Độ dày của text
        // fontStyle: FontStyle.italic, //style kiểu chữ, mặc định là thẳng đứng bình thường (italic: nghiêng)
        fontFamily: "JetBrainsMono", //thay đổi font chữ (ghi bằng string) | Có font đã được hỗ trợ sẵn trong flutter | Có thể thêm font mới (tạo thư mục assets/fonts và copy vào -> Cài ở file pubspect.yaml)
        wordSpacing: 1, //Khoảng cách giữa các chữ với nhau
        letterSpacing: 1, //Khoảng cách các chữ cái trong 1 từ
        // decoration: TextDecoration.underline, //underline: gạch chân bên dưới, overline: gạch chân bên trên, lineThrough: gạch giữa

        // shadows: <Shadow>[ //Tìm cách đơn giản hơn: ShadowText()
        //   Shadow(
        //     offset: Offset(10.0, 10.0),
        //     blurRadius: 3.0,
        //     color: Color.fromARGB(255, 0, 0, 0),
        //   ),
        //   Shadow(
        //     offset: Offset(10.0, 10.0),
        //     blurRadius: 8.0,
        //     color: Color.fromARGB(125, 0, 0, 255),
        //   ),
        // ],

      ), //là widget

    );
  }
}



/*
Phân biệt StatelessWidget và StatefulWidget
StalessWidget: Xây dựng giao diện bằng các widget tĩnh, không tương tác với người dùng (cố định) như: Text
Stateful: Xây dựng widget động, tương tác với người dùng (như button, nút like, tương tác dữ liệu, vuốt màn hình ...)
 */
