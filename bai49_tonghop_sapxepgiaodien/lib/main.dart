import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: TongHopSapXepGiaoDien(),
      ),
    ),
  ));
}

/* Tổng hợp sắp xếp giao diện
Dùng Container bao ngoài một Column (để tạo padding)
Dùng Column bên trong chứa các children là Row
Bên trong Row() chứa các children tuỳ tạo. Riêng với các children đầu tiên dùng SizedBox bao ngoài để tạo width đều nhau
 */
class TongHopSapXepGiaoDien extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
           const Row(
            children: [
              SizedBox(
                width: 90,
                child: Text("UserName: ", style: TextStyle(fontSize: 15, color: Colors.grey)),
              ),
              Text("Nguyen Van A", style: TextStyle(fontSize: 15, color: Colors.black)),
            ],
          ),
          const SizedBox(height: 10,),
          const Row(
            children: [
              SizedBox(
                width: 90,
                child: Text("Email: ", style: TextStyle(fontSize: 15, color: Colors.grey),)
              ),
              Text("abc@gmail.com", style: TextStyle(fontSize: 15, color: Colors.black),)
            ],
          ),
          const SizedBox(height: 10,),
          const Row(
            children: [
              SizedBox(
                width: 90,
                child: Text("Address: ", style: TextStyle(fontSize: 15, color: Colors.grey),)
              ),
              Text("Hoàn Kiếm, HN", style: TextStyle(fontSize: 15, color: Colors.black),)
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: Text("Cancel", style: TextStyle(fontSize: 15, color: Colors.white),),
                ),
              ),
              const SizedBox(width: 10,),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: Text("OK", style: TextStyle(fontSize: 15, color: Colors.white),),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
