
import 'package:flutter/material.dart';

void main() {
  runApp(const IkinciBaharApp());
}

class IB {
  static const burgundy = Color(0xFF54202F);
  static const cream = Color(0xFFF8F0E5);
  static const gold = Color(0xFFC5A15A);
}

class IkinciBaharApp extends StatelessWidget {
  const IkinciBaharApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'İkinciBahar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: IB.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: IB.burgundy,
          primary: IB.burgundy,
          secondary: IB.gold,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.spa_rounded,
                size: 75,
                color: IB.gold,
              ),
              const SizedBox(height: 20),
              const Text(
                'İkinciBahar',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: IB.burgundy,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Hayat yeniden başlar...',
                style: TextStyle(
                  fontSize: 19,
                  color: IB.burgundy,
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                '30 yaş ve üzeri yetişkinler için '
                'yeni dostluklar, güzel başlangıçlar '
                've ciddi ilişkiler.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: IB.burgundy,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegisterScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'HEMEN ÜYE OL',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Giriş sistemi hazırlanıyor.'),
                    ),
                  );
                },
                child: const Text('Zaten üyeyim – Giriş yap'),
              ),
              const SizedBox(height: 25),
              const Text(
                '30+ YAŞ ÜSTÜ TANIMA VE ARKADAŞLIK PLATFORMU',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, color: IB.burgundy),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  DateTime? birthDate;
  String purpose = 'Ciddi ilişki ve evlilik';

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  int calculateAge(DateTime date) {
    final today = DateTime.now();
    int age = today.year - date.year;

    if (today.month < date.month ||
        (today.month == date.month && today.day < date.day)) {
      age--;
    }

    return age;
  }

  Future<void> selectBirthDate() async {
    final today = DateTime.now();

    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime(today.year - 35),
      firstDate: DateTime(1900),
      lastDate: DateTime(today.year - 30, today.month, today.day),
      helpText: 'Doğum tarihini seç',
    );

    if (selected != null) {
      setState(() => birthDate = selected);
    }
  }

  void continueRegistration() {
    if (nameController.text.trim().isEmpty) {
      showMessage('Lütfen görünen adını gir.');
      return;
    }

    if (birthDate == null || calculateAge(birthDate!) < 30) {
      showMessage('Üyelik için en az 30 yaşında olmalısın.');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VerificationScreen(
          name: nameController.text.trim(),
          age: calculateAge(birthDate!),
          purpose: purpose,
        ),
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Üyelik oluştur'),
        backgroundColor: IB.cream,
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Text(
            'Yeni bir başlangıç!',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: IB.burgundy,
            ),
          ),
          const SizedBox(height: 25),
          const Text('Görünen adın'),
          const SizedBox(height: 8),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              hintText: 'Adını yaz',
              filled: true,
            ),
          ),
          const SizedBox(height: 22),
          const Text('Doğum tarihin'),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: selectBirthDate,
            icon: const Icon(Icons.calendar_month),
            label: Text(
              birthDate == null
                  ? 'Doğum tarihi seç'
                  : '${birthDate!.day}.${birthDate!.month}.${birthDate!.year}',
            ),
          ),
          const SizedBox(height: 22),
          const Text('Tanışma amacın'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: purpose,
            decoration: const InputDecoration(filled: true),
            items: const [
              DropdownMenuItem(
                value: 'Ciddi ilişki ve evlilik',
                child: Text('Ciddi ilişki ve evlilik'),
              ),
              DropdownMenuItem(
                value: 'Arkadaşlık',
                child: Text('Arkadaşlık'),
              ),
              DropdownMenuItem(
                value: 'Her ikisi de',
                child: Text('Her ikisi de'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => purpose = value);
              }
            },
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: IB.burgundy,
                foregroundColor: Colors.white,
              ),
              onPressed: continueRegistration,
              child: const Text('DEVAM ET'),
            ),
          ),
        ],
      ),
    );
  }
}

class VerificationScreen extends StatelessWidget {
  final String name;
  final int age;
  final String purpose;

  const VerificationScreen({
    super.key,
    required this.name,
    required this.age,
    required this.purpose,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Güvenli üyelik')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.verified_user_rounded,
              size: 85,
              color: IB.gold,
            ),
            const SizedBox(height: 20),
            const Text(
              'Yüzünü doğrulayalım',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: IB.burgundy,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'Merhaba $name!\n'
              'Yaş: $age\n'
              'Tanışma amacı: $purpose',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, height: 1.7),
            ),
            const SizedBox(height: 25),
            const Text(
              'Telefon ve selfie doğrulaması '
              'sonraki geliştirme aşamasında bağlanacaktır.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 25),
            const Icon(
              Icons.camera_alt_rounded,
              size: 55,
              color: IB.burgundy,
            ),
            const SizedBox(height: 10),
            const Text('Güvenli tanışma, gerçek profiller.'),
          ],
        ),
      ),
    );
  }
}
