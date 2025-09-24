import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: MyCalculator(),
    ),
  ));
}

class MyCalculator extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return MyCalculatorWidget();
  }
}

class MyCalculatorWidget extends State<MyCalculator>{
  var numberA = TextEditingController();
  var numberB = TextEditingController();
  var textSt = const TextStyle(fontSize: 18, color: Colors.grey);
  double? ketqua; //Muốn cập nhật (động) thì phải khai báo toàn cục (Mỗi lần setState() sẽ load lại hàm build)

  @override
  Widget build(BuildContext context) {

    String textKetqua = "Kết quả: ${ketqua ?? 0}";

    return Scaffold(
      body: Center(
        child: Container(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            // mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 20,),
              Image.asset("assets/images/calculator.jpg", width: 150, height: 150,),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: numberA,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Nhập số A",
                    hintStyle: textSt,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: numberB,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Nhập số B",
                    hintStyle: textSt,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(width: 5,),
                  Expanded(
                    child: ElevatedButton(
                        onPressed: (){
                          //Phải khai báo lấy số trực tiếp tại đây cho mỗi lần click (để bên ngoài sẽ không cập nhật đúng)
                          double? a = double.tryParse(numberA.text) ?? 0;
                          double? b = double.tryParse(numberB.text) ?? 0;
                          //Tính kết quả và cập nhật lại giao diện
                          ketqua = a + b;
                          setState(() {

                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text("+", style: TextStyle(fontSize: 20, color: Colors.white),),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        //Phải khai báo lấy số trực tiếp tại đây cho mỗi lần click (để bên ngoài sẽ không cập nhật đúng)
                        double? a = double.tryParse(numberA.text) ?? 0;
                        double? b = double.tryParse(numberB.text) ?? 0;
                        //Tính kết quả và cập nhật lại giao diện
                        ketqua = a - b;
                        setState(() {

                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text("-", style: TextStyle(fontSize: 20, color: Colors.white),),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        //Phải khai báo lấy số trực tiếp tại đây cho mỗi lần click (để bên ngoài sẽ không cập nhật đúng)
                        double? a = double.tryParse(numberA.text) ?? 0;
                        double? b = double.tryParse(numberB.text) ?? 0;
                        //Tính kết quả và cập nhật lại giao diện
                        ketqua = a * b;
                        setState(() {

                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text("x", style: TextStyle(fontSize: 20, color: Colors.white),),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        //Phải khai báo lấy số trực tiếp tại đây cho mỗi lần click (để bên ngoài sẽ không cập nhật đúng)
                        double? a = double.tryParse(numberA.text) ?? 0;
                        double? b = double.tryParse(numberB.text) ?? 0;
                        //Tính kết quả và cập nhật lại giao diện
                        ketqua = a / b;
                        setState(() {

                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text("/", style: TextStyle(fontSize: 20, color: Colors.white),),
                    ),
                  ),
                  SizedBox(width: 5,),
                ],
              ),
              SizedBox(height: 10,),
              Text(textKetqua, style: const TextStyle(fontSize: 26, color: Colors.black),),
            ],
          ),
        ),
      ),
    );
  }
}
