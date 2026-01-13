import 'package:flutter/cupertino.dart';
import 'package:flutter_basic/T04_1.dart';
import 'package:flutter/material.dart';
void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget { 
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("My App"),
          backgroundColor: Colors.pink[200],
        ),
        body: Counter(),
      ),
    );
  }
}

//กดได้แต่เลขจะไม่นับ
// class Counter extends StatelessWidget {
//   const Counter({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column( //ในข้อความยาวลงมาแนวตั้ง
//             mainAxisAlignment: MainAxisAlignment.center, //การจัดตำแหน่ง children ให้อยู่กึ่งกลางตามแกนหลัก (main axis) อันนี้เป็น cloumn เลยเป้นแนวตั้ง
//             children: [
//               ElevatedButton(onPressed: () {}, child: Text("Add")),
//               Text("Counter:0"),
//             ],
//           );
//   }
// }

class Counter extends StatefulWidget {
  const Counter({super.key});
  final _name = "Counter App";

  @override
  State<Counter> createState() => _Counter();
}

//สร้างclass ที่จะเก็บ state ของเราไว้ (ต้องสร้างเเยก)
class _Counter extends State<Counter> {
  //Class นี้เอาไว้เก็บ state จริงๆ
  int _count = 0; //ใส่ _ ให้เป็น private field

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column( //ในข้อความยาวลงมาแนวตั้ง
          mainAxisAlignment: MainAxisAlignment.center, //การจัดตำแหน่ง children ให้อยู่กึ่งกลางตามแกนหลัก (main axis) อันนี้เป็น cloumn เลยเป้นแนวตั้ง
          children: [
          ElevatedButton(onPressed: () {
            //increment counter
            setState(() {
              _count = _count + 1;
            });
          }, child: Text("Add")),
          Text("${widget._name}: $_count"),
          //widget._name = การใช้ตัวแปรผ่าน widget reference ผ่าน attribute ที่ชื่อ widget
        ],
      ),
    );
  }
}