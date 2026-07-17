import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weight Converter',
      debugShowCheckedModeBanner: false, // ซ่อนแถบ Debug ด้านขวาบนเพื่อความสวยงาม
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // เปิดใช้งาน Material 3 ดีไซน์ล่าสุด
      ),
      home: const MyHomePage(title: 'เครื่องแปลงหน่วย ปอนด์ ➔ กิโลกรัม'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _poundsController = TextEditingController();

  double _kilograms = 0.0;
  double _pounds = 0.0;

  void _calculate() {
    setState(() {
      _pounds = double.tryParse(_poundsController.text) ?? 0.0;
      // ใช้ค่าแปลงมาตรฐาน 1 ปอนด์ ≈ 0.45359237 กิโลกรัม
      _kilograms = _pounds * 0.45359237;
    });
  }

  @override
  void dispose() {
    _poundsController.dispose(); // คืนหน่วยความจำเมื่อไม่ใช้ Controller แล้ว
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),

              // การ์ดแสดงผลลัพธ์ขนาดใหญ่ที่มองเห็นชัดเจน
              Card(
                elevation: 0,
                color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
                  child: Column(
                    children: [
                      const Text(
                        'ผลลัพธ์การแปลงน้ำหนัก',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${_kilograms.toStringAsFixed(4)} กก.',
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'จาก ${_pounds.toStringAsFixed(2)} ปอนด์',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // กล่องกรอกข้อมูลที่ออกแบบให้มีขอบมนและไอคอนที่ชัดเจน
              TextField(
                controller: _poundsController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (value) => _calculate(), // แปลงค่าทันทีขณะกำลังพิมพ์
                decoration: InputDecoration(
                  labelText: "น้ำหนัก (ปอนด์)",
                  hintText: "กรอกตัวเลขที่นี่",
                  prefixIcon: const Icon(Icons.scale_outlined),
                  suffixText: "lbs",
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ปุ่มกดแปลงหน่วยแบบโมเดิร์น
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                onPressed: _calculate,
                icon: const Icon(Icons.swap_horiz_rounded),
                label: const Text(
                  "คำนวณหน่วย",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
