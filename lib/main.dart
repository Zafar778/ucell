import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ytelecom UI',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.purple,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ucell',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.call, color: Colors.white),
                      SizedBox(width: 10),
                      Icon(Icons.sms, color: Colors.white),
                      SizedBox(width: 10),
                      Icon(Icons.account_circle, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.all(16),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  gridItem(
                    Icons.language,
                    "Internet paketlar",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InternetPaketlarPage(),
                        ),
                      );
                    },
                  ),
                  gridItem(
                    Icons.description,
                    "Tariflar",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TariflarPage(),
                        ),
                      );
                    },
                  ),
                  gridItem(
                    Icons.timer,
                    "Daqiqa paketlar",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DaqiqaPaketlarPage(),
                        ),
                      );
                    },
                  ),
                  gridItem(
                    Icons.article,
                    "Aksiya va Yangiliklar",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AksiyaYangiliklarPage(),
                        ),
                      );
                    },
                  ),
                  gridItem(
                    Icons.sms,
                    "SMS paketlar",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SmsPaketlarPage(),
                        ),
                      );
                    },
                  ),
                  gridItem(
                    Icons.dialpad,
                    "USSD Kodlar va Xizmatlar",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UssdKodlarPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        shape: const CircleBorder(),
        child: const Icon(Icons.home, color: Colors.white),
        onPressed: () {},
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        color: Colors.purple,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.face, color: Colors.white),
                  SizedBox(width: 40),
                  Icon(
                    Icons.account_balance_wallet_rounded,
                    color: Colors.white,
                  ),
                ],
              ),
              Row(
                children: const [
                  Icon(Icons.person, color: Colors.white),
                  SizedBox(width: 40),
                  Icon(Icons.settings, color: Colors.white),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget gridItem(IconData icon, String title, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.purple, width: 2),
          // <== rangini o‘zgartirdim
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.grey[700]),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey[800]),
            ),
          ],
        ),
      ),
    );
  }
}

// Internet Paketlar Page
class InternetPaketlarPage extends StatelessWidget {
  const InternetPaketlarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> paketlar = [
      {
        "name": "4G Oy",
        "narxi": "60,000 so'm",
        "ussd": "*110*59#",
        "desc": "Faqat 4G uchun oylik 30000 MB",
      },
      {"name": "1 GB", "narxi": "10,000 so'm", "ussd": "*101*1*1#"},
      {"name": "2 GB", "narxi": "17,000 so'm", "ussd": "*102*1*1#"},
      {"name": "5 GB", "narxi": "30,000 so'm", "ussd": "*105*1*1#"},
      {"name": "10 GB", "narxi": "50,000 so'm", "ussd": "*110*1*1#"},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Internet Paketlar"),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: paketlar.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final paket = paketlar[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paket["name"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text("Narxi: ${paket["narxi"]}"),
                  if (paket.containsKey("desc")) ...[
                    const SizedBox(height: 4),
                    Text(
                      paket["desc"]!,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                  const SizedBox(height: 6),
                  Text(
                    "USSD: ${paket["ussd"]}",
                    style: const TextStyle(color: Colors.purple),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Tariflar Page
class TariflarPage extends StatelessWidget {
  const TariflarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> tariflar = [
      {
        "name": "Birinchi Tarif",
        "narxi": "20,000 so'm",
        "desc": "Ishonchli tarif",
      },
      {
        "name": "Ikkinchi Tarif",
        "narxi": "30,000 so'm",
        "desc": "Tezkor tarif",
      },
      {"name": "Uchinchi Tarif", "narxi": "40,000 so'm", "desc": "Yangi tarif"},
      {
        "name": "To‘rtinchi Tarif",
        "narxi": "50,000 so'm",
        "desc": "Premium tarif",
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tariflar"),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: tariflar.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final tarif = tariflar[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tarif["name"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text("Narxi: ${tarif["narxi"]}"),
                  const SizedBox(height: 4),
                  Text(
                    tarif["desc"]!,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Daqiqa Paketlar Page
class DaqiqaPaketlarPage extends StatelessWidget {
  const DaqiqaPaketlarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> daqiqaPaketlar = [
      {"name": "100 daqiqa", "narxi": "8,000 so'm", "ussd": "*111*100#"},
      {"name": "300 daqiqa", "narxi": "20,000 so'm", "ussd": "*111*300#"},
      {"name": "500 daqiqa", "narxi": "30,000 so'm", "ussd": "*111*500#"},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daqiqa Paketlar"),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: daqiqaPaketlar.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final paket = daqiqaPaketlar[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: ListTile(
              title: Text(
                paket["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Narxi: ${paket["narxi"]}"),
                  Text(
                    "USSD: ${paket["ussd"]}",
                    style: const TextStyle(color: Colors.purple),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Aksiya va Yangiliklar Page
class AksiyaYangiliklarPage extends StatelessWidget {
  const AksiyaYangiliklarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> aksiyalar = [
      {"name": "Yozgi aksiya", "desc": "Yozda maxsus chegirmalar"},
      {
        "name": "Do‘stlarga bonus",
        "desc": "Do‘stingizni ulashtiring va bonus oling",
      },
      {"name": "Internet tunlari", "desc": "Tunlari chegirmali internet"},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aksiya va Yangiliklar"),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: aksiyalar.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final aksiya = aksiyalar[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: ListTile(
              title: Text(
                aksiya["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                aksiya["desc"]!,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          );
        },
      ),
    );
  }
}

// SMS Paketlar Page
class SmsPaketlarPage extends StatelessWidget {
  const SmsPaketlarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> smsPaketlar = [
      {"name": "50 SMS", "narxi": "5,000 so'm", "ussd": "*123*50#"},
      {"name": "100 SMS", "narxi": "8,000 so'm", "ussd": "*123*100#"},
      {"name": "200 SMS", "narxi": "14,000 so'm", "ussd": "*123*200#"},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("SMS Paketlar"),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: smsPaketlar.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final paket = smsPaketlar[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: ListTile(
              title: Text(
                paket["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Narxi: ${paket["narxi"]}"),
                  Text(
                    "USSD: ${paket["ussd"]}",
                    style: const TextStyle(color: Colors.purple),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// USSD Kodlar Page
class UssdKodlarPage extends StatelessWidget {
  const UssdKodlarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> ussdKodlar = [
      {"name": "Balansni tekshirish", "kod": "*100#"},
      {"name": "Internet qoldig‘ini tekshirish", "kod": "*107#"},
      {"name": "Tarif haqida ma'lumot", "kod": "*102#"},
      {"name": "Xizmatlarni yoqish/o‘chirish", "kod": "*111#"},
      {"name": "Chiquvchi qo‘ng‘iroqlarni bloklash", "kod": "*33*0000#"},
      {"name": "Chiquvchi qo‘ng‘iroqlarni blokni yechish", "kod": "#33*0000#"},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("USSD Kodlar va Xizmatlar"),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: ussdKodlar.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final kod = ussdKodlar[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: ListTile(
              title: Text(
                kod["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                kod["kod"]!,
                style: const TextStyle(color: Colors.purple),
              ),
            ),
          );
        },
      ),
    );
  }
}
