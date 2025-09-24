import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyImages(),
      ),
    ),
  ));
}

/*
Mẫu điển hình đặt trong Container -> Chỉ cần điền trực tiếp widget cho kiểu ảnh:

- ClipRRect: Ảnh có thể bo góc
Container(
  width: 200, height: 200,
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20), // Image border
    child: Image.asset('assets/images2/lotus_10.jpg', fit: BoxFit.cover,),
  ),
)

- ClipOval: Ảnh tròn
ClipOval(
  child: Image.asset('assets/images/lotus_1.jpg', fit: BoxFit.cover, width: 200, height: 200,),
),
 */

/*
+ Cấu hình để sử dụng image tại local ở file pubspec.yaml
  assets:
    - assets/images/
+ Tạo file assets (ngang cấp lib) -> images hoặc nhiều thư mục khác (Ảnh để dạng viết liền không dấu, không viết hoa)
 */

/*
Các kiểu Image:
1. Circular image (without border)
- CircleAvatar: Có child để tạo widget bên trong (tự tạo căn chỉnh) Dùng NetworkImage('link') làm backgroundImage hoặc child làm image
- ClipOval: Không có sẵn text, có thể dùng ảnh Image.asset('link_local') | Image.network('link')

2. Circular image (with border)
- Dùng CircleAvatar bao lấy ClipOval rồi tạo padding

3. Rounded image (without border): Ảnh bo góc
- ClipRRect
4. Rounded image (with border): Ảnh bo góc có viền
 */

class MyImages extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //Dùng Container để chỉnh kích thước
            Container(
              width: 200, height: 200,
              decoration: BoxDecoration(color: Colors.lightGreen, borderRadius: BorderRadius.circular(10)),
              child: CircleAvatar(
                radius: 48,
                backgroundImage: NetworkImage('https://raw.githubusercontent.com/minhviet123tv/file/main/lotus_4.jpg'), //Dùng ảnh link
                child: Align(
                  alignment: Alignment.bottomCenter,
                    child: Container(
                        margin: EdgeInsets.only(bottom: 30),
                        child: Text("CircleAvatar", style: TextStyle(color: Colors.white),)),
                ),
              ),
            ),
            Container(
              width: 200, height: 200, color: Colors.blue,
              child: ClipOval(
                child: Image.asset("assets/images/lotus_1.jpg", fit: BoxFit.cover,),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 200, height: 200, color: Colors.yellow,
              child: CircleAvatar(
                backgroundColor: Colors.pink,
                child: Padding(
                  padding: const EdgeInsets.all(8.0), //Viền tạo được chính là nền của CircleAvatar
                  child: ClipOval(
                    child: SizedBox.fromSize(
                      size: Size.fromRadius(double.infinity), //Lấy hết kích thước hoặc ghi số
                      child: Image.asset('assets/images2/lotus_8.jpg', fit: BoxFit.cover,),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: 200, height: 200, //Không dùng color của Container
              padding: EdgeInsets.all(10), // Border width
              decoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
              child: ClipOval(
                child: SizedBox.fromSize(
                  size: Size.fromRadius(48), // Image radius
                  child: Image.asset('assets/images2/lotus_9.jpg', fit: BoxFit.cover,),
                ),
              ),
            )
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 200, height: 200,
              padding: EdgeInsets.all(10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20), // Image border
                child: Image.asset('assets/images2/lotus_10.jpg', fit: BoxFit.cover,),
              ),
            ),
            Container(
              width: 200, height: 200, //Không dùng color của Container
              padding: EdgeInsets.only(top: 8, bottom: 8, left: 5, right: 5), // Border width
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset('assets/images2/lotus_7.jpg', fit: BoxFit.cover,),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Container(
//   width: 200,
//   height: 200,//MediaQuery.of(context).size.width, //
//   color: Colors.blue,
//   child: Image.asset("assets/images/lotus_1.jpg", fit: BoxFit.cover,),
// ),
