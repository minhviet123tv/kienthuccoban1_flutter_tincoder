//Bước 1: Khai báo import thư viện
import 'package:flutter/material.dart';

//Bước 2: Hàm main (Hàm đầu tiên sẽ chạy khi mở ứng dụng, web ...)
void main() {

  //Bước 3: Hàm run app (Khởi động app, web ...)
  runApp(const MaterialApp(

    //Bước 4: Sử dụng các widget (thành phần xây dựng giao diện người dùng)
    home: Text('Text here! Hello World'), //home: Có vẻ giống như khung bao toàn app, web
  ));

  // runApp(const MyApp());
}

