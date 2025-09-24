import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyItem(),
      ),
    ),
  ));
}

/*
Tạo item cho list
Có thể không cần dùng Container bao ngoài, ở đây để mục đích nhìn cho rõ
 */

class MyItem extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Container(
              //   width: 60,
              //   height: 40,
              //   color: Colors.red,
              //   child: Image.asset('assets/images/lotus_7.jpg', fit: BoxFit.cover,),
              // ),
              ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: Image.asset('assets/images/lotus_7.jpg', fit: BoxFit.cover, width: 80, height: 80,),
              ),
              const SizedBox(width: 10,),
              const Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Nguyễn Văn Thanh", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                    Text("Hoàn Kiếm, Hà Nội.", style: TextStyle(fontSize: 18),),
                  ],
                ),
              ),
              Container(
                width: 20,
                height: 20,
                color: Colors.green,
              ),
              const SizedBox(width: 10,),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    color: Colors.orange,
                  ),
                  Text("20", style: TextStyle(fontSize: 18),)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

