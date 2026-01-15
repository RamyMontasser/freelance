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
        // إعداد ثيم بسيط بألوان مريحة (Teal)
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const EchoTextScreen(),
    );
  }
}

class EchoTextScreen extends StatefulWidget {
  const EchoTextScreen({super.key});

  @override
  State<EchoTextScreen> createState() => _EchoTextScreenState();
}

class _EchoTextScreenState extends State<EchoTextScreen> {
  // 1. Controller: للتحكم في النص الموجود داخل حقل الإدخال
  final TextEditingController _textController = TextEditingController();

  // 2. Variable: متغير لتخزين النص الذي سيتم عرضه
  String _displayedText = "";

  // دالة لتحديث النص عند الضغط على الزر
  void _updateText() {
    setState(() {
      _displayedText = _textController.text;
    });

    // إخفاء لوحة المفاتيح (Keyboard) بعد الضغط لإعطاء تجربة مستخدم أفضل
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    // تنظيف الـ Controller عند إغلاق الشاشة لتجنب استهلاك الذاكرة
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Text Echo'),
        centerTitle: true,
        backgroundColor: Colors.teal.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- حقل الإدخال ---
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                labelText: 'أدخل النص هنا',
                hintText: 'اكتب شيئاً...',
                prefixIcon: const Icon(Icons.text_fields),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),

            const SizedBox(height: 20),

            // --- زر العرض ---
            ElevatedButton.icon(
              onPressed: _updateText,
              icon: const Icon(Icons.visibility),
              label: const Text(
                'اعرض النص',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                elevation: 5,
              ),
            ),

            const SizedBox(height: 40),

            // --- منطقة عرض النتيجة ---
            // نظهر هذه المنطقة فقط إذا كان هناك نص للعرض
            if (_displayedText.isNotEmpty) ...[
              const Text(
                "النص المدخل هو:",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: Text(
                  _displayedText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
