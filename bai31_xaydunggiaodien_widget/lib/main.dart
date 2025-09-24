//Bước 1: Khai báo import thư viện
import 'package:flutter/material.dart';

//Bước 2: Hàm main (Hàm đầu tiên sẽ chạy khi mở ứng dụng, web ...)
void main() {
  //Bước 3: Hàm run app (Khởi động app, web ...)
  runApp(MaterialApp(
    //Bước 4: Sử dụng các widget (thành phần xây dựng giao diện người dùng)
    //home: Giống như toàn giao diện màn hình; SafeArea: An toàn, không chồng lên nhau; Scaffold: Khung màn hình
    /*
    Giao diện xây từ trong ra ngoài hay từ ngoài vào trong đều được, xây giao diện ở đâu thì có thể bấm atl+enter ở đó để thêm các yếu tố, thành phần
    Dấu phẩy "," để triển khai các widget ngang hàng với nhau
    Có những thành phần là const và không phải const (Theo dữ liệu gốc của flutter)
     */

    home: SafeArea(
      child: Scaffold(

        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Tự học flutter 1"),
        ),

        // body: const Center(child: Text("Hello world!!!")),
        // body: Center(child: MyWidget1Stateless(true)),
        body: Center(child: MyWidget2Stateful(true),),

      ),
    ),

    debugShowCheckedModeBanner: false, //(Xoá nhãn debug)

  ));
}

//II. Xây dựng giao diện dạng 1: Tự custom widget bằng StatelessWidget (tĩnh)
//Ghi đè hàm build (để trả về widget)
class MyWidget1Stateless extends StatelessWidget {

  final bool loading;

  //constructor
  const MyWidget1Stateless(this.loading, {super.key});

  @override
  Widget build(BuildContext context) {
    //Trả về theo trạng thái của loading (tự tạo): loading progress (true) hoặc text (false)
    return loading ? const CircularProgressIndicator() : const Text("StatelessWidget");
  }
}

//III.1 Xây dựng giao diện dạng 2: StatefulWidget (động) - Cần 2 class
//Hàm (override) createState() trong class 1: return class thứ 2 xây dựng giao diện (bằng hàm build)
class MyWidget2Stateful extends StatefulWidget {

  //1. Tham số (có thể truyền sang MyWidget2 - class xây dựng giao diện)
  final bool loading;

  //2. Hàm khởi tạo
  MyWidget2Stateful(this.loading);

  //3. Hàm trả về widget (dùng class 2)
  @override
  State<StatefulWidget> createState() {
    return MyWidget2();
  }

}

//III.2 class 2 xây dựng giao diện widget cho class 1 (StatefulWidget) => Trả về hàm build giống như dùng StatelessWidget
//class 2 sẽ extends đến State<class extends StatefulWidget> đang xây dựng (chờ được truyền đến)
class MyWidget2 extends State<MyWidget2Stateful>{

  //1. Biến
  late bool _localLoading; //đặt late: khai báo sau

  //2. Hàm khởi tạo những giá trị ban đầu (trước hàm build) - chỉ dùng cho StatefullWidget
  @override
  void initState() {
    super.initState();

    //Muốn dùng tham số loading của class 1 thì phải dùng truyền tham số thay thế từ class 1 vào class 2 bằng widget (widget.loading)
    _localLoading  = widget.loading;
  }

  //3. Hàm build widget cho class 1
  @override
  Widget build(BuildContext context) {

    return _localLoading ? FloatingActionButton(child: Text("Button1"), onPressed: (){onClickButton1();}) : const CircularProgressIndicator();
    //Đối tượng động thì không để const | FloatingActionButton: Button (động), Xử lý khi click là onPressed: (){hàm thực hiện;}
  }

  //4. Hàm (tự tạo) sự kiện click button
  void onClickButton1(){
    //Hàm set (load) lại giao diện: Khi click button sẽ thực hiện đổi _localLoading => load lại giao diện ở hàm build
    setState(() {
      _localLoading = false;
    });
  }

}

/*
Phân biệt StatelessWidget và StatefulWidget
StalessWidget: Xây dựng giao diện bằng các widget tĩnh, không tương tác với người dùng (cố định) như: Text
Stateful: Xây dựng widget động, tương tác với người dùng (như button, nút like, tương tác dữ liệu, vuốt màn hình ...)
 */
