import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Calculate1Page()),
              );
            },
            child: Text("คำนวณพื้นที่สี่เหลี่ยม"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Calculate2Page()),
              );
            },
            child: Text("แปลงกิโลเมตรเป็นเมตร"),
          ),
        ],
      ),
    );
  }
}

// หน้าคำนวณ 1 : พื้นที่สี่เหลี่ยม
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่ = กว้าง * ยาว
  // output = input1 * input2

  // ====== ประกาศตัวแปร, คำนวณ ======
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      // ใส่สูตร แทนค่าตัวแปร
      area = w * l;
    });
  }

  // ====== สร้างหน้าจอ ======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลี่ยม')),
      body: Column(
        children: [
          Text("กว้าง ${w} เมตร  ยาว ${l} เมตร"),
          Text("พื้นที่สี่เหลี่ยม เท่ากับ ${area} ตารางเมตร"),
          TextField(
            controller: widthController,
            decoration: InputDecoration(
              label: Text("กว้าง (เมตร)"),
              icon: Icon(Icons.looks_one),
              iconColor: Colors.pink,
            ),
          ),
          TextField(
            controller: lengthController,
            decoration: InputDecoration(
              label: Text("ยาว (เมตร)"),
              icon: Icon(Icons.looks_two),
              iconColor: Colors.pink,
            ),
          ),
          ElevatedButton(
            onPressed: calculate,
            child: Text("คำนวณ"),
          ),
        ],
      ),
    );
  }
}

// หน้าคำนวณ 2 : กิโลเมตรเป็นเมตร
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  // เมตร = กิโลเมตร * 1000
  // output = input1 * 1000

  // ====== ประกาศตัวแปร, คำนวณ ======
  final kmController = TextEditingController();

  double km = 0;
  double m = 0;

  void calculate() {
    km = double.tryParse(kmController.text) ?? 0;

    setState(() {
      // ใส่สูตร แทนค่าตัวแปร
      m = km * 1000;
    });
  }

  // ====== สร้างหน้าจอ ======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แปลงกิโลเมตรเป็นเมตร')),
      body: Column(
        children: [
          Text("ระยะทาง ${km} กิโลเมตร"),
          Text("เท่ากับ ${m} เมตร"),
          TextField(
            controller: kmController,
            decoration: InputDecoration(
              label: Text("ระยะทาง (กิโลเมตร)"),
              icon: Icon(Icons.looks_one),
              iconColor: Colors.pink,
            ),
          ),
          ElevatedButton(
            onPressed: calculate,
            child: Text("คำนวณ"),
          ),
        ],
      ),
    );
  }
}
