import 'package:bai58_route_dieuhuongmanhinh_truyendulieu/example_route_tutorial.dart';
import 'package:bai58_route_dieuhuongmanhinh_truyendulieu/model.dart';
import 'package:flutter/material.dart';

//I. Class page1 sử dụng đơn giản và cơ bản, không có dữ liệu truyền đến, không có tham số
class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Title Page 1"),
        backgroundColor: Colors.green[500],
      ),
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Text page 1", style: TextStyle(fontSize: 20),),
          ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, "/home");
              },
              child: Text("Go to Home"),
          ),
        ],
      )),
    );
  }
}

//II. Nhận dữ liệu truyền đến bằng model trong hàm build bằng ModalRoute.of(context)!.settings.arguments as TênModel
class Page2 extends StatelessWidget {

  static const nameRoute = "Page2";

  @override
  Widget build(BuildContext context) {

    //Nhận dữ liệu truyền đến (trong model) bằng ModalRoute
    final pageInfoHere = ModalRoute.of(context)!.settings.arguments as PageInfo;

    return Scaffold(
      appBar: AppBar(
        title: Text(pageInfoHere.title), //Không thể đặt const vì là thành phần động
        backgroundColor: Colors.lightBlue,
      ),
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(pageInfoHere.message, style: TextStyle(fontSize: 20),),
          ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, Page3.nameRoute,
                arguments: PageInfo("Title from page 2", "message from page 2"));
                },
              child: const Text("Go to page 3"),
          ),
        ],
      )),
    );
  }
}

//III. Nhận dữ liệu truyền đến (từ onGenerateRoute) bằng tham số của class (Khi gọi class thì phải truyền tham số)
class Page3 extends StatelessWidget {

  static const nameRoute = "Page3";
  final String title; //Nếu không đặt final thì nên đặt private
  final String message;

  //Hàm khởi tạo. Khi gọi phải truyền tham số. Bắt buộc thì dùng required (khi không nhận null)
  Page3({required this.title, required this.message, super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(title), //Không thể đặt const vì là thành phần động
        backgroundColor: Colors.lightBlue,
      ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(message, style: const TextStyle(fontSize: 20, color: Colors.green),),
              ElevatedButton(
                  onPressed: (){

                    //Cách 1: Điều hướng tại địa phương
                    Navigator.push(context, MaterialPageRoute(builder: (builder){
                        return MyApp();
                      }),

                    );

                    //Cách 2: Điều hướng bằng onGenerateRoute của MaterialApp
                    // Navigator.pushNamed(
                    //     context,
                    //     Page2.nameRoute,
                    //     arguments: PageInfo("title from page3", "message from page3")
                    // );

                    },
                  child: const Text("Goto Page 2"),
              ),
              ElevatedButton(
                onPressed: (){
                  Navigator.pushNamed(context, "/home");
                },
                child: const Text("Go to Home"),
              ),
            ],
      )),
    );
  }
}