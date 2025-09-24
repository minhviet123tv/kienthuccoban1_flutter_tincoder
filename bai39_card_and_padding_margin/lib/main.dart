import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/*
Card là một bố cục (layout) tạo giao diện chứa các widget bên trong, tương tự như Container, Expanded, SizedBox ... Nhưng có thể tạo bóng elevation
Padding: Dùng bao quanh đối tượng được bao | Khoảng cách với chính nội dung của nó (bên trong)
Margin: Khoảng cách với đối tượng bên ngoài (xung quanh)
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

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          color: Colors.pink,
          margin: const EdgeInsets.all(20), //Cách xung quanh card
          shape: RoundedRectangleBorder( //Điều khiển viền | Nếu không đặt thì mặc định bo góc khoảng 10, không có viền
            borderRadius: BorderRadius.circular(15), //Bo góc
            side: const BorderSide(width: 3, color: Colors.green), //viền
          ),
          elevation: 5, //đổ bóng
          shadowColor: Colors.blue, //màu bóng
          child: const Padding(
            //Khoảng cách của Text với bên ngoài (chứa nó)
            padding: EdgeInsets.fromLTRB(100, 50, 100, 50), //đơn vị pixel, có nhiều kiểu lựa chọn EdgeInsets.kiểu
            child: Text("VietCoder", style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),

        Card(
          elevation: 2,
          child: ClipPath( //Bo thêm 1 lần nữa cho viền của Container
            clipper: ShapeBorderClipper(shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Container(
              height: 200,
              width: 300,
              decoration: BoxDecoration(
                  border: Border(right: BorderSide(color: Colors.green, width: 15))),
            ),

          ),
        )
      ],
    );
  }
}
