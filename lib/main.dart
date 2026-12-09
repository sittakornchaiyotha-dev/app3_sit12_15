
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF536DFE),
        ),
        fontFamily: 'Roboto',
      ),
      home: const MenuPage(),
    );
  }
}

// ================= MENU PAGE =================

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FF),
      appBar: AppBar(
        title: const Text(
          'แอปพลิเคชันคำนวณ',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF536DFE),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE8ECFF),
              Color(0xFFF8F9FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),

                const Center(
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: Color(0xFF536DFE),
                    child: Icon(
                      Icons.calculate_rounded,
                      size: 55,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    'WELCOME',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF303F9F),
                    ),
                  ),
                ),

                const Center(
                  child: Text(
                    'เลือกเมนูที่ต้องการใช้งาน',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  'เมนูการใช้งาน',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF303F9F),
                  ),
                ),

                const SizedBox(height: 18),

                _menuCard(
                  context,
                  icon: Icons.crop_square_rounded,
                  title: 'คำนวณพื้นที่สี่เหลี่ยม',
                  subtitle: 'คำนวณพื้นที่จากความกว้างและความยาว',
                  color: const Color(0xFF536DFE),
                  page: const Calculate1Page(),
                ),

                const SizedBox(height: 18),

                _menuCard(
                  context,
                  icon: Icons.swap_horiz_rounded,
                  title: 'แปลงกิโลเมตรเป็นเมตร',
                  subtitle: 'แปลงหน่วยระยะทางได้อย่างรวดเร็ว',
                  color: const Color(0xFF00BFA5),
                  page: const Calculate2Page(),
                ),

                const Spacer(),

                const Center(
                  child: Text(
                    'Calculation App',
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required Color color,
        required Widget page,
      }) {
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 29,
                backgroundColor: color.withOpacity(0.12),
                child: Icon(icon, size: 32, color: color),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= CALCULATE AREA =================

class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  // สูตรคำนวณเดิม ไม่เปลี่ยนแปลง
  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      area = w * l;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FF),
      appBar: AppBar(
        title: const Text(
          'คำนวณพื้นที่สี่เหลี่ยม',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF536DFE),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const SizedBox(height: 15),

            const Icon(
              Icons.crop_square_rounded,
              size: 85,
              color: Color(0xFF536DFE),
            ),

            const SizedBox(height: 12),

            const Text(
              'คำนวณพื้นที่สี่เหลี่ยม',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF303F9F),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    const Text(
                      'กรอกข้อมูล',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 22),

                    TextField(
                      controller: widthController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'ความกว้าง (เมตร)',
                        prefixIcon: const Icon(
                          Icons.looks_one_rounded,
                          color: Color(0xFF536DFE),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF3F5FF),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    TextField(
                      controller: lengthController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'ความยาว (เมตร)',
                        prefixIcon: const Icon(
                          Icons.looks_two_rounded,
                          color: Color(0xFF536DFE),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF3F5FF),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: calculate,
                        icon: const Icon(Icons.calculate_rounded),
                        label: const Text(
                          'คำนวณพื้นที่',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF536DFE),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF536DFE),
                    Color(0xFF7986FF),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.check_circle_outline_rounded,
                    color: Colors.white,
                    size: 38,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'ผลลัพธ์การคำนวณ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'พื้นที่ ${area.toString()}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'ตารางเมตร',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'กว้าง $w เมตร × ยาว $l เมตร',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= KM TO METER =================

class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  final kmController = TextEditingController();

  double km = 0;
  double m = 0;

  // สูตรคำนวณเดิม ไม่เปลี่ยนแปลง
  void calculate() {
    km = double.tryParse(kmController.text) ?? 0;

    setState(() {
      m = km * 1000;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FFFC),
      appBar: AppBar(
        title: const Text(
          'แปลงกิโลเมตรเป็นเมตร',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF00BFA5),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const SizedBox(height: 15),

            const Icon(
              Icons.swap_horiz_rounded,
              size: 85,
              color: Color(0xFF00BFA5),
            ),

            const SizedBox(height: 12),

            const Text(
              'แปลงหน่วยระยะทาง',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00897B),
              ),
            ),

            const Text(
              'กิโลเมตร (km) → เมตร (m)',
              style: TextStyle(
                fontSize: 15,
                color: Colors.blueGrey,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    const Text(
                      'กรอกระยะทาง',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 22),

                    TextField(
                      controller: kmController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'ระยะทาง (กิโลเมตร)',
                        prefixIcon: const Icon(
                          Icons.route_rounded,
                          color: Color(0xFF00BFA5),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF0FFFC),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: calculate,
                        icon: const Icon(Icons.sync_alt_rounded),
                        label: const Text(
                          'แปลงหน่วย',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00BFA5),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF00BFA5),
                    Color(0xFF64D8CB),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.check_circle_outline_rounded,
                    color: Colors.white,
                    size: 38,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'ผลลัพธ์การแปลงหน่วย',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${m.toString()} เมตร',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$km กิโลเมตร × 1,000',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
