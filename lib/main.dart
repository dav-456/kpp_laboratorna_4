import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Валідація вводу RegExp',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const ValidationScreen(),
    );
  }
}

class ValidationScreen extends StatefulWidget {
  const ValidationScreen({super.key});

  @override
  State<ValidationScreen> createState() => _ValidationScreenState();
}

class _ValidationScreenState extends State<ValidationScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  String _resultMessage = '';
  Color _messageColor = Colors.black;

  void _validateForm() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      setState(() {
        _resultMessage = '🎉 Валідація успішна! Всі дані введені вірно.';
        _messageColor = Colors.green;
      });
    } else {
      setState(() {
        _resultMessage = '❌ Помилка валідації. Перевірте правильність вводу.';
        _messageColor = Colors.red;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лабораторна №4: Валідація'),
        backgroundColor: Colors.teal.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: FormBuilder(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Форма перевірки даних',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // ================= EMAIL =================
                FormBuilderTextField(
                  name: 'email',
                  decoration: const InputDecoration(
                    labelText: 'Електронна пошта (Email)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Поле не може бути порожнім';
                    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                    if (!emailRegex.hasMatch(value)) return 'Невірний формат email';
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // ================= КАРТКА (16 ЦИФР) =================
                FormBuilderTextField(
                  name: 'credit_card',
                  decoration: const InputDecoration(
                    labelText: 'Номер банківської картки',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                    hintText: '1234567812345678',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Поле не може бути порожнім';
                    final cardRegex = RegExp(r'^\d{16}$');
                    if (!cardRegex.hasMatch(value)) return 'Має бути рівно 16 цифр';
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                rmBuilderTextField(2
                  name: 'date',
                  decoration: const InputDecoration(
                    labelText: 'Дата у форматі DD.MM.YYYY',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                    hintText: '31.12.2026',
                  ),
                  keyboardType: TextInputType.datetime,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Поле не може бути порожнім';
                    }

                    final dateRegex = RegExp(
                        r'^(0[1-9]|[12][0-9]|3[01])\.(0[1-9]|1[0-2])\.(19|20)\d\d$'
                    );

                    if (!dateRegex.hasMatch(value)) {
                      return 'Невірний формат дати. Використовуйте DD.MM.YYYY (напр. 25.10.2024)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),


                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: _validateForm,
                  child: const Text('Перевірити дані', style: TextStyle(fontSize: 16)),
                ),
                const SizedBox(height: 30),

                // Відображення результату валідації
                if (_resultMessage.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: _messageColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _messageColor),
                    ),
                    child: Text(
                      _resultMessage,
                      style: TextStyle(color: _messageColor, fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}