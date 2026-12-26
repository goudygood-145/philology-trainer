import 'package:flutter/material.dart';

void main() {
  runApp(const PhilologyTrainerApp());
}

class PhilologyTrainerApp extends StatelessWidget {
  const PhilologyTrainerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Philology Trainer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F4E5F),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeShellScreen(),
      ),
    );
  }
}

class HomeShellScreen extends StatelessWidget {
  const HomeShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tracks = [
      ('عبری و آرامی', 'کتاب مقدس، طومارهای قمران، میشنا و گمارا'),
      ('عربی کلاسیک', 'متون تاریخی، کلامی و فلسفی'),
      ('انگلیسی پژوهشی', 'واژگان و ساختار متون ادیان و فلسفه'),
      ('لاتین', 'خوانش متون کلاسیک و کلامی'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('تمرین روزانهٔ متون کهن'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'نسخهٔ پایه (v0.1) — کاملاً آفلاین',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'زیرساخت برنامه بدون مجوز اینترنت آماده است. در گام بعد قفل امنیتی و موتور درس‌های ۲ تا ۳ دقیقه‌ای اضافه می‌شود.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: tracks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final (title, subtitle) = tracks[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text('${index + 1}'),
                      ),
                      title: Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(subtitle),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
