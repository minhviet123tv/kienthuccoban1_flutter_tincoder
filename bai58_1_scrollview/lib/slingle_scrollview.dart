import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

/*
Cách tạo widget để sử dụng lại nhiều lần (dùng nhiều nhưng có form chung):
- Tạo class widget (Như chứa 1 TextField) có những setup chung và có thể nhận đầu vào là các tham số riêng
- Khi sử dụng nhiều lần chỉ cần tạo truyền những tham số riêng, còn những setup chung thì để trong class
 */
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: LoginPage(),
      ),
    );
  }

}

/* Màn hình LoginPage
- Dùng Container -> decoration: BoxDecoration() -> gradient: LinearGradient() để tạo màu gradient cho Container
- Đổ bóng nghiêng theo hình Container -> decoration: BoxDecoration() -> boxShadow: [BoxShadow()] có thể chọn đậm nhạt bằng màu
- Đổ bóng thẳng, vuông nói chung có thể dùng PhysicalModel()
 */
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        // color: Colors.grey, //chỉ dùng 1 setup color cho Container
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purpleAccent, Colors.orange],
            begin: Alignment.topLeft,
            // end: Alignment(0.8, 1),
          ),
        ),

        //Cho cả phần nội dung vào một SingleChildScrollView (Khi gõ chữ, màn hình ngang, kích thước không đủ sẽ cuộn được trang)
        child: SingleChildScrollView(
          child: WidgetBodyLoginPage(),
        ),
      ),
    );
  }

  //Phần nội dung của trang
  Widget WidgetBodyLoginPage() {

    var textEmailControl = TextEditingController();
    var textPasswordControl = TextEditingController();

    //Có thể cho toàn bộ phần child là Column vào Một Container để xác định kích thước (cũng là kích thước tối đa) nếu dùng cho cả web
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 30,),
        Container(
          alignment: Alignment.center,
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.fromLTRB(20, 10, 30, 30),
          decoration: const BoxDecoration(
            color: Colors.pink,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(20)),
            boxShadow: [BoxShadow(
              color: Colors.black26,
              spreadRadius: 1,
              blurRadius: 10,
              offset: Offset(0, 3), //x và y
            )],
          ),
          transform: Matrix4.rotationZ(-0.1),
          child: const Text("MyShop", style: TextStyle(fontSize: 50, color: Colors.white, fontWeight: FontWeight.w800),),
        ),
        Container(
          width: double.infinity,
          // color: Colors.white, //Không dùng color bên ngoài khi đã có decoration
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              color: Colors.white
          ),
          child: Column(
            children: [
              TextField(
                controller: textEmailControl,
                maxLines: 1, //dòng
                maxLength: 32, //số lượng ký tự
                enabled: true, //cho phép sử dụng
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.start, //Căn vị trí chữ gợi ý và chữ gõ vào\
                style: const TextStyle(color: Colors.blue), //kiểu dáng chữ sẽ gõ vào
                decoration: const InputDecoration(
                  hintText: "Email",
                  hintStyle: TextStyle(color: Colors.grey),
                  // icon: Icon(Icons.email), //icon đầu dòng không nằm trong ô gõ
                  prefixIcon: Icon(Icons.email_outlined), //icon đầu dòng nằm trong ô gõ chữ
                  // border: OutlineInputBorder( //Viền ngoài của TextField -> Trạng thái chung mặc định (Không hiểu sao chưa đổi được màu viền)
                  //   borderSide: BorderSide(color: Colors.orange),
                  //   borderRadius: BorderRadius.all(Radius.circular(30)), //Bo góc viền
                  // ),
                  focusedBorder: OutlineInputBorder( //Viền ngoài của TextField -> Khi có focus
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(10)), //Bo góc viền
                  ),
                  enabledBorder: OutlineInputBorder( //Viền ngoài của TextField -> Khi được phép gõ vào (enabled: true)
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.all(Radius.circular(10)), //Bo góc viền
                  ),
                ),

              ),
              TextField(
                controller: textPasswordControl,
                maxLines: 1, //dòng
                // maxLength: 32, //số lượng ký tự
                enabled: true, //cho phép sử dụng
                keyboardType: TextInputType.text,
                obscureText: true, //Ẩn sau mỗi lần gõ (hay dùng cho password)
                textAlign: TextAlign.start, //Căn vị trí chữ gợi ý và chữ gõ vào\
                style: const TextStyle(color: Colors.blue), //kiểu dáng chữ sẽ gõ vào
                decoration: const InputDecoration(
                  hintText: "Password",
                  hintStyle: TextStyle(color: Colors.grey),
                  // icon: Icon(Icons.email), //icon đầu dòng không nằm trong ô gõ
                  prefixIcon: Icon(Icons.lock_rounded), //icon đầu dòng nằm trong ô gõ chữ
                  // border: OutlineInputBorder( //Viền ngoài của TextField -> Trạng thái chung mặc định (Không hiểu sao chưa đổi được màu viền)
                  //   borderSide: BorderSide(color: Colors.orange),
                  //   borderRadius: BorderRadius.all(Radius.circular(30)), //Bo góc viền
                  // ),
                  focusedBorder: OutlineInputBorder( //Viền ngoài của TextField -> Khi có focus
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(10)), //Bo góc viền
                  ),
                  enabledBorder: OutlineInputBorder( //Viền ngoài của TextField -> Khi được phép gõ vào (enabled: true)
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.all(Radius.circular(10)), //Bo góc viền
                  ),
                ),

              ),
              const SizedBox(height: 10,),
              ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4201FF), //4201FFFF -> 0xFF 4201FF (chuyển đuôi FF vào đầu 0x => 0xFF)
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                child: const Text("LOGIN", style: TextStyle(color: Colors.white, fontFamily: "KlarnaText"),),
              ),
              const SizedBox(height: 10,),
              const Text(
                "SIGNUP INSTEAD",
                style: TextStyle(
                  fontFamily: "KlarnaText",
                  color: Color(0xFF4201FF),
                  // fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10,),
      ],
    );
  }
}