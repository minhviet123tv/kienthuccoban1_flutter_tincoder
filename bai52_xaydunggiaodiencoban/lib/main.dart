import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyWidget(),
      ),
    ),
  ));
}

/*
- Column, Row, Stack: Tạo bố cục
- Container, Expanded, Flexible, SizedBox, Card: Tạo thành phần con bên trong
- Căn chỉnh vị trí:
Positioned (Căn theo lề 4 phía),
Align (Căn theo vị trí chính, dùng cho đối tượng nhỏ hơn nơi được chứa),
Center (Căn giữa)
 */

/*
- Muốn sử dụng ảnh phải mở assets ở file pubspec.yaml:   assets: - assets/images/... đến thư mục cuối (có thể thêm nhiều đường dẫn) | Chú ý vị trí trí đặt code
Xong rồi mới đưa String đầy đủ: Image.asset("assets/images/lotus_1.jpg"),
- Căn chỉnh theo widget bao ngoài, fit theo kiểu (BoxFit.cover như kiểu CenterCrop), fit theo width hoặc height của đối tượng cha
- Ảnh theo link: Image.network('https://raw.githubusercontent.com/minhviet123tv/file/main/lotus_4.jpg'),
 */
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity, //MediaQuery.of(context).size.width, //
          color: Colors.green,
          child: Image.asset("assets/images/lotus_3.jpg", fit: BoxFit.cover,),
        ),
        Positioned(
          bottom: 20, left: 10, right: 10,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 10,
            shadowColor: Colors.black,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text("Tincoder", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                  SizedBox(height: 10,),
                  Text(
                    "Kênh chia sẻ kiến thức lập trình hoàn toàn miễn phí. Kênh chia sẻ kiến thức lập trình hoàn toàn miễn phí. ",
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 18,),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

