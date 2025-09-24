import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: MyPage(),
    ),
  ));
}

class MyPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return MyWidget();
  }
}

/*
TextFeild(): Nhập dữ liệu văn bản từ người dùng
- controller: nơi chứa dữ liệu nhập (khai báo final toàn cục của class)
- decoration: chứa InputDecoration() để thiết kế TextFeild
- onSubmitted: sự kiện sau khi click nút hoàn thành (check) ở bàn phím
- onEditingComplete: sự kiện sau khi hoàn thành TextFeild
Chú ý: Khi để trong Row() thì phải được bao ngoài bởi trường khác: Expanded, Container, SizedBox ...
Gán giá trị cho text trong TextFeild: myTextFieldController.text = "type text!";
 */
class MyWidget extends State<MyPage>{
  @override
  Widget build(BuildContext context) {

    final myTextFieldController = TextEditingController();

    //Dọn dẹp bộ điều khiển khi tiện ích được xử lý (hình như không cần nữa)
    // @override
    // void dispose() {
    //   super.dispose();
    //   myInputText.dispose();
    // }

    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller: myTextFieldController,
            onSubmitted: (_){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(myTextFieldController.text)));}, //Click trên bàn phím
            onEditingComplete: () {FocusScope.of(context).nextFocus();} ,
            decoration: const InputDecoration(
              // border: InputBorder.none,
              hintText: "Enter text here",
              hintStyle: TextStyle(color: Colors.grey),
            ),

          ),
          ElevatedButton(
              onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(myTextFieldController.text)));
                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        content: Text(myTextFieldController.text),
                      );
                    },
                );
                // myTextFieldController.text = "done!"; //Thay đổi text của TextFeild
              },
              child: Text("Button"),
          ),
        ],
      ),
    );
  }

}
