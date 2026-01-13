import 'package:flutter/material.dart'; // Standard cross plafrom
import 'package:flutter_basic/T04_2.dart';
void main() {
  runApp(const MyApp());
}

//เกี่ยวกับ StatelessWidget
class MyApp extends StatelessWidget {
  const MyApp({super.key}); //constructor สามารถรับ argument ที่ชื่อ key และส่งค่ากลับไปหา parent มันได้
  final ImageURL = //ตัวแปรเก็บ URl รูป
    "https://images.pexels.com/photos/35308304/pexels-photo-35308304.jpeg" ;

  @override
  Widget build(BuildContext context) { //build ต้อง return widget
    return MaterialApp( //MaterialApp เป็น widget
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text("MyApp")),
          backgroundColor: Colors.amber[300],
        ),
        body: Column(
          children: [
            Container( //ทำหน้าที่คล้าย div
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10), //ใส่เป็น pixel ไม่ได้, คำสั่งsetรอบด้าน
              clipBehavior: Clip.antiAlias, // ให้ตัดตามขอบโค้ง
              decoration: BoxDecoration( //ทำให้ขอบโค้ง
                color: Colors.red[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Wrap(
                spacing: 10, //ทำให้มันห่างจากัน
                runSpacing: 10,
                alignment: WrapAlignment.center,
                runAlignment: WrapAlignment.center,
                children: [
                  Text("Meow Meow Meow1"), 
                  Text("My daddy1"),
                  // Image.network( 
                  //   ImageURL, //เอารูปมาโชว์ โดยใช้ตัวแปร ImageURL กรณีเอารูปมาจากด้านนอก
                  //   width: 60,//กำหนดขนาด
                  //   ),
                  Image.asset("assets/img1.jpg", width: 60,), //เอามาจากในเครื่องเรา
                  Icon(Icons.airline_seat_flat), 
                  ElevatedButton(
                    onPressed: () {}, //onPressed ต้องตามด้วบย function
                    child: Row( //อยากได้อะไรมากกว่า 1 อย่างให้ใช้ row
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("click"),
                        Icon(Icons.airline_seat_flat),
                      ],
                    ), 
                    ) 
                  ],
                ),
            ),
            Container( //ทำหน้าที่คล้าย div
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10), //ใส่เป็น pixel ไม่ได้, คำสั่งsetรอบด้าน
              clipBehavior: Clip.antiAlias, // ให้ตัดตามขอบโค้ง
              decoration: BoxDecoration( //ทำให้ขอบโค้ง
                color: Colors.red[400],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Wrap(
                spacing: 10, //ทำให้มันห่างจากัน
                runSpacing: 10,
                alignment: WrapAlignment.center,
                runAlignment: WrapAlignment.center,
                children: [
                  Text("Meow Meow Meow2"), 
                  Text("My daddy2"),
                  // Image.network( 
                  //   ImageURL, //เอารูปมาโชว์ โดยใช้ตัวแปร ImageURL กรณีเอารูปมาจากด้านนอก
                  //   width: 60,//กำหนดขนาด
                  //   ),
                  Image.asset("assets/img1.jpg", width: 60,), //เอามาจากในเครื่องเรา
                  Icon(Icons.airline_seat_flat), 
                  ElevatedButton(
                    onPressed: () {}, //onPressed ต้องตามด้วบย function
                    child: Row( //อยากได้อะไรมากกว่า 1 อย่างให้ใช้ row
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("click"),
                        Icon(Icons.airline_seat_flat),
                      ],
                    ), 
                    ) 
                  ],
                ),
            ),
            Row(
              children: [
                Expanded( //“บังคับให้ลูกขยายพื้นที่” ให้เต็มพื้นที่ว่างที่เหลืออยู่ Horizontal (แนวนอน)
                flex: 2, //อัตตราส่วนพื้นที่ที่แบ่งกันในหน้าจอ
                  child: Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.red
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.amber
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    ); 
  }
}
