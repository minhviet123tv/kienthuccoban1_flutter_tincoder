import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyFlexible(),
      ),
    ),
  ));
}

/*
Expanded và Flexible
Expanded: Lấp đầy khoảng trống có sẵn (theo tỷ lệ chứ không phụ thuộc kích thước bên trong - cho đối tượng trực thuộc)
Flexible: Có thể điều chỉnh kích thước bên trong
 */
class MyExpanded extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.blue,
          ),
        ),
        Expanded(
          flex: 2,
          child: Container(
            color: Colors.green,
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.orange,
          ),
        ),
      ],
    );
  }
}

class MyFlexible extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          flex: 1,
          fit: FlexFit.loose, //loose: nới lỏng, có thể thay đổi kích thước | tight: chặt chẽ (để tight thì Flexible hoàn toàn giống Expanded, lấp đầy khoảng trống)
          child: Container(
            height: 100,
            color: Colors.grey,
          ),
        ),
        Flexible(
          flex: 2,
          fit: FlexFit.tight,
          child: Container(
            color: Colors.green,
          ),
        ),
        Flexible(
          flex: 1,
          fit: FlexFit.tight,
          child: Container(
            color: Colors.red,
          ),
        ),
      ],
    );
  }
}
