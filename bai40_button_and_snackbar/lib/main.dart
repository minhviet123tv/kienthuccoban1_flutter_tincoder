import 'package:flutter/material.dart';

/*
TextButton
Có thể xử lý hàm tuỳ ý khi click:
Cách 1: onPressed: disable ? null : (){print("Clicked Outlined Button");}
Cách 2: onPressed: (){if(a != 1){return;} else {print(a);}}
 */

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyHomePage(),
      ),
    ),
  ));
}

class MyHomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return MyHomePageWidget();
  }
}

class MyHomePageWidget extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          MyWidgetTextButton(),
          TextButtonDisable(),
          MyElevatedButton(),
          MyOutlinedButton(),
          MyIconButton(),
        ],
      ),
    );
  }

  //Có thể để các hàm tạo Widget trong class này (thay vì tạo nhiều class)
}

/*I. TextButton
Các thành phần cơ bản hay sử dụng khi tạo TextButton:
- Text (trong child)
- Click button
- Style gồm: color, size, padding, margin (bao bên ngoài bởi container), shape (Tạo kiểu cho nền button),
shadow (dùng elevation, shadowColor),
border (side: const BorderSide(width: 2, color:  Colors.deepOrange - Trong style),
- icon (Dùng TextButton.icon, nếu không có icon thì chỉ cần dùng TextButton) -> Đổi child thành label,
disable
 */
class MyWidgetTextButton extends StatelessWidget {
  const MyWidgetTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    //Dùng container bao bên ngoài TextButton để có thể thêm thuộc tính (cho phần bên trong là TextButton)
    return Container(
      margin: const EdgeInsets.all(20),
      child: TextButton.icon(
        //Tạo widget TextButton trước
        onPressed: () {
          // print("Click TextButton!");
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("TextButton"),));
        },
        icon: const Icon(
          Icons.access_alarm,
          size: 30,
        ),
        label: const Text(
          'Text Button 1',
          style: TextStyle(fontSize: 28),
        ), //Nếu không dùng icon thì đổi thành tham số child
      ),
    );
  }
}

class TextButtonDisable extends StatelessWidget {
  TextButtonDisable({super.key});

  @override
  Widget build(BuildContext context) {
    //Widget TextButton (Không để const vì có động là hàm click) | Có thể xử lý hàm tuỳ ý khi click, vd: (){if(a != 1){return;} else {print(a);}}
    return Container(
      margin: const EdgeInsets.all(10),
      child: TextButton(
        onPressed: null, //(){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Disable Button")));},
        // style: TextButton.styleFrom(
        //   backgroundColor: Colors.pinkAccent,
        //   disabledBackgroundColor: Colors.grey,
        //   disabledForegroundColor: Colors.white,
        //   padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        //   elevation: 8,
        //   shadowColor: Colors.grey.withOpacity(0.7),
        // ),
        child: const Text("Text Button 2 - Disable", style: TextStyle(fontSize: 28)),
      ),
    );
  }
}

/*
II. ElevatedButton
Các thành phần tương tự các button khác:
- Text (trong child, nếu có icon thì trong label)
- Click button
- Style
- icon
 */
class MyElevatedButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(30),
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text("Elevated Button"),
                action: SnackBarAction(
                  label: 'action',
                  onPressed: () {  },
                ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00A905), //VD: 00A905FF -> 00A905 FF -> 0xFF 00A905
          foregroundColor: Colors.white,
          // minimumSize: const Size(300, 80),
          padding: const EdgeInsets.all(30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 10,
          shadowColor: Colors.black.withOpacity(1.0),
        ),
        icon: const Icon(
          Icons.add,
          size: 30,
        ),
        label: const Text(
          "Elevated Button",
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}

/*
III. OutlinedButton: Xử lý cả 2 trường hợp null và có sự kiện click
 */
class MyOutlinedButton extends StatelessWidget {
  bool disable = false;

  MyOutlinedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(30),
      child: OutlinedButton.icon(
        onPressed: disable
            ? null
            : () {
                // print("Clicked Outlined Button");
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Outlined Button")));
              },
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.orange,
          // minimumSize: const Size(200, 50),
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 8,
          shadowColor: Colors.black.withOpacity(1),
          side: const BorderSide(width: 2, color: Colors.orange),
          disabledBackgroundColor: Colors.grey,
          disabledForegroundColor: Colors.white.withOpacity(0.5),
        ),
        icon: const Icon(
          Icons.account_circle,
          size: 30,
        ),
        label: const Text(
          'Outlined Button',
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}

class MyIconButton extends StatefulWidget {
  const MyIconButton({super.key});

  @override
  State<MyIconButton> createState() => _MyIconButtonState();
}

class _MyIconButtonState extends State<MyIconButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'content',
                style: TextStyle(fontSize: 20),
              ),
              action: SnackBarAction(
                label: 'Action',
                onPressed: () {},
              ), //Có thể có action hoặc không
            ),
          );
        },
        color: Colors.red,
        icon: Icon(Icons.add),
        tooltip: "Long click vào hiện chữ",
    );

  }
}
