import 'dart:ffi';

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MySizedBox(),
      ),
    ),
  ));
}

/*
Dạng như container nhưng đơn giản hơn (khi biết trước chiều rộng, cao), gồm: width, height, child
Dùng SizedBox.expand: Để có kích thước kín màn hình (hoặc nơi chứa mà không cần phải ghi kích thước)
Có thể tạo SizedBox trống (chỉ có kích thước): Dùng làm khoảng trống
Chú ý: Kích thước kéo dài vô cùng (hết màn hình): double.infinity (trên mọi thiết bị)
 */
class MySizedBox extends StatelessWidget{
  const MySizedBox({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      // width: 200, // Số pixel hoặc double.infinity (chiếm hêt màn hình)
      // height: double.infinity,
      child: ElevatedButton(
        onPressed: () { print("Viet"); },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          )
        ),
        child: const Text('VietCoder', style: TextStyle(fontSize: 25),),
      ),
    );
  }
}

