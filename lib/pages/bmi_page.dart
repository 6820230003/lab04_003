import 'package:flutter/material.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController _wieghtController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  String _bmiResult = '0.00';
  String _bmiStatus = 'ยังไม่ได้คำนวณ';

  void _calculateBmi() {
    if (formKey.currentState!.validate()) {
      try {
        double weight = double.parse(_wieghtController.text);
        double heightInCm = double.parse(_heightController.text);
        double heightInMeters = heightInCm / 100;

        double bmi = weight / (heightInMeters * heightInMeters);

        String status = '';
        if (bmi < 18.5) {
          status = 'ผอม (น้ำหนักน้อยกว่าเกณฑ์)';
        } else if (bmi >= 18.5 && bmi <= 22.9) {
          status = 'สมส่วน (น้ำหนักปกติ)';
        } else if (bmi >= 23.0 && bmi <= 24.9) {
          status = 'ท้วม (น้ำหนักเกิน)';
        } else if (bmi >= 25.0 && bmi <= 29.9) {
          status = 'อ้วนระดับ 1 (โรคอ้วนระดับเริ่มต้น)';
        } else {
          status = 'อ้วนระดับ 2 (โรคอ้วนอันตราย)';
        }
        
        setState(() {
          _bmiResult = bmi.toStringAsFixed(2);
          _bmiStatus = status;
        });
      } catch (e) {
        setState(() {
          _bmiResult = 'ข้อมูลไม่ถูกต้อง';
          _bmiStatus = 'โปรดตรวจสอบการกรอกข้อมูล';
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text("นํ้าหนัก (กิโลกรัม)", style: TextStyle(fontSize: 16)),
              const SizedBox(height: 5),
              TextFormField(
                controller: _wieghtController,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return "กรุณาใส่นํ้าหนัก";
                  }
                  if (double.tryParse(value) == null) {
                    return "ต้องเป็นตัวเลขเท่านั้น";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "กรอกนํ้าหนัก (กก.)",
                  labelText: "นํ้าหนัก",
                  prefixIcon: const Icon(Icons.line_weight),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              
              const SizedBox(height: 20),

              const Text("ส่วนสูง (เซนติเมตร)", style: TextStyle(fontSize: 16)),
              const SizedBox(height: 5),
              TextFormField(
                controller: _heightController,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return "กรุณาใส่ส่วนสูง";
                  }
                  if (double.tryParse(value) == null) {
                    return "ต้องเป็นตัวเลขเท่านั้น";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "กรอกส่วนสูง (ซม.)",
                  labelText: "ส่วนสูง",
                  prefixIcon: const Icon(Icons.height),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _calculateBmi,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "คำนวณค่า BMI",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),

              const SizedBox(height: 40),
              
              const Text(
                "ผลลัพธ์ BMI:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                _bmiResult,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, 
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                _bmiStatus,
                style: const TextStyle(fontSize: 22, color: Colors.blueGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}