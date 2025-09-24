import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyContainer1(),
      ),
    ),
  ));
}

/*
I. Container: khung tự tạo (gần giống layout, div, là thành phần bên trong Scaffold) dùng bao quanh các thành phần bên trong, gồm các thành phần cơ bản
Color
Khi không/hoặc có child
alignment (Căn chỉnh vị trí cho đối tượng bên trong - 9 vị trí chính): Alignment, AlignmentDirectional (trục ngược), FactionalOffset (trục lấy toạ độ không có số âm từ 0 đến 1 và 0.5 ở giữa)
padding
margin
decoration (trang trí, tạo kiểu), dùng: color, shape, borderRadius, border
transform
 */
class MyContainer1 extends StatelessWidget{
  const MyContainer1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.orange,
      width: 200,
      height: double.infinity,
      alignment: Alignment.centerLeft, //Bản chất là set toạ độ (x,y) cho đối tượng bên trong với biên độ x (trái qua phải): -1 đến 0 đến 1, y: từ trên xuống dưới (-1 đến 0 đến 1) (Hình container tương ứng với trục xOy với gốc ở giữa trung tâm)
      // alignment: const Alignment(-1, 0),
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(20),
      child: const Text("Container1", style: TextStyle(fontSize: 30, color: Colors.white),),
    );
  }

}

//II. Tạo kiểu cho container bằng decoration
class MyContainer2 extends StatelessWidget{
  const MyContainer2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.orange, //Chỉ dùng color ở đây hoặc color trong decoration (không thể dùng cùng lúc)
      width: 200,
      height: 200,
      alignment: Alignment.centerLeft, //Bản chất là set toạ độ (x,y) cho đối tượng bên trong với biên độ x (trái qua phải): -1 đến 0 đến 1, y: từ trên xuống dưới (-1 đến 0 đến 1) (Hình container tương ứng với trục xOy với gốc ở giữa trung tâm)
      // alignment: const Alignment(-1, 0),
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.rectangle,
          borderRadius: const BorderRadius.all(Radius.circular(20)), //Bo góc
          border: Border.all(width: 3, color: Colors.pink), //Viền bao ngoài
      ),
       child: const Text("Container2", style: TextStyle(fontSize: 30, color: Colors.white),),
    );
  }
}

//III. Dùng transform
class MyContainer3 extends StatelessWidget{
  const MyContainer3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      width: 200,
      height: 200,
      alignment: Alignment.center, //Bản chất là set toạ độ (x,y) cho đối tượng bên trong với biên độ x (trái qua phải): -1 đến 0 đến 1, y: từ trên xuống dưới (-1 đến 0 đến 1) (Hình container tương ứng với trục xOy với gốc ở giữa trung tâm)
      transform: Matrix4.rotationZ(0.2),
      child: const Text("Container3", style: TextStyle(fontSize: 30, color: Colors.white),),
    );
  }
}

