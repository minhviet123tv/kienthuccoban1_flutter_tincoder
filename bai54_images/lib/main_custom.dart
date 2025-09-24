import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/*
Các kiểu dữ liệu ảnh:
- Image: Hình ảnh thông thường sử dụng ImageProvider
- Image.assets: Load hình ảnh từ project trong thư mục assets
- Image.file: Load hình ảnh từ System.folder
- Image.memory: Load hình ảnh từ memory
- Image.Network: Load hình ảnh từ mạng network
 */
void main(){
  runApp(CupertinoApp(
    home: SafeArea(
      child: Scaffold(
        body: MyWidget2(),
      ),
    ),
  ));
}

class MyWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, //min: Chỉ bao quanh các children, max: dài nhất có thể (tuỳ chiều dài màn hình)
        children: [
          ClipOval(
            child: Image.asset('assets/images/lotus_1.jpg', fit: BoxFit.cover, width: 200, height: 200,),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset('assets/images2/lotus_9.jpg', fit: BoxFit.cover, width: 200, height: 200,),
          ),
        ],
      ),
    );
  }
}

class MyWidget2 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, //min: Chỉ bao quanh các children, max: dài nhất có thể (tuỳ chiều dài màn hình)
        children: [
          Row(
            children: [
              ClipOval(
                child: Image.asset('assets/images/lotus_1.jpg', fit: BoxFit.cover, width: 200, height: 200,),
              ),
              Container(
                width: 200, height: 200,
                child: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0), //viền
                    child: ClipOval(
                      child: SizedBox.fromSize(
                        size: Size.fromRadius(double.infinity), //kích thước ảnh mở từ trong ra
                        child: Image.asset('assets/images/lotus_2.jpg', fit: BoxFit.cover,),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset('assets/images2/lotus_9.jpg', fit: BoxFit.cover, width: 200, height: 200,),
              ),
              Container(
                width: 200, height: 200,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.purpleAccent, borderRadius: BorderRadius.circular(20)), //Viền của Container
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/images2/lotus_10.jpg', fit: BoxFit.cover,),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}