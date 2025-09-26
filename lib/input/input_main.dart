import 'package:based_project/input/checkbox_field.dart';
import 'package:based_project/input/currency_number_field.dart';
import 'package:based_project/input/custom_option_dropdown.dart';
import 'package:based_project/input/custom_text_field.dart';
import 'package:based_project/input/date_field.dart';
import 'package:based_project/input/number_field.dart';
import 'package:based_project/input/search_field.dart';
import 'package:flutter/material.dart';

class InputMain extends StatefulWidget {
  const InputMain({super.key});

  @override
  State<InputMain> createState() => _InputMainState();
}

class _InputMainState extends State<InputMain> {
  int? selectedValue;
  final TextEditingController textController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController searchController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController currencyController = TextEditingController();

  bool _obscurePassword = true;

  List<OptionsModel> dummyOptions = [
    OptionsModel(code: 'B001', name: 'Branch 1'),
    OptionsModel(code: 'B002', name: 'Branch 2'),
  ];

  OptionsModel? selectedOption;
  DateTime? _pickedDate;
  TimeOfDay? _pickedTime;
  bool isChecked = false;
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Input'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            const Center(
              child: Text(
                'Input Text',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black87,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: 'Text Input',
              hintText: 'Enter your text input',
              controller: textController,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: 'Email Address',
              hintText: 'Enter your email',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              label: 'Password',
              hintText: 'Enter your password',
              prefixIcon: Icons.lock_outline,
              obscureText: _obscurePassword,
              controller: passwordController,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
            ),
            const SizedBox(height: 10),
            SearchField(
              controller: searchController,
              hintText: 'Cari nama karyawan',
              onChanged: (value) {
                debugPrint('keyword: $value');
              },
            ),
            const SizedBox(height: 10),
            MultiLineField(
              label: 'Deskripsi',
              hintText: 'Tulis deskripsi di sini…',
              controller: descriptionController,
              onChanged: (val) {
                // misal mau handle perubahan
                debugPrint('Isi: $val');
              },
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'Input Picker',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black87,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 10),
            SelectDateField(
              label: 'Tanggal Lahir',
              selectedDate: _pickedDate,
              onDateSelected: (date) {
                setState(() => _pickedDate = date);
              },
            ),
            const SizedBox(height: 10),
            SelectTimeField(
              label: 'Jam Masuk',
              selectedTime: _pickedTime,
              onTimeSelected: (time) {
                setState(() => _pickedTime = time);
              },
              borderColor: Colors.blue,
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'Input Angka',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black87,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 10),
            NumberField(
              label: 'Jumlah',
              hintText: 'Masukkan angka',
              controller: numberController,
              onChanged: (val) {
                debugPrint('Angka: $val');
              },
            ),
            const SizedBox(height: 10),
            NumberField(
              label: 'Nomor HP',
              hintText: 'Masukkan nomor HP',
              controller: phoneController,
              maxLength: 12,
              onChanged: (val) {
                debugPrint('Angka: $val');
              },
            ),
            const SizedBox(height: 10),
            CurrencyField(
              label: 'Harga',
              hintText: 'Masukkan harga',
              controller: currencyController,
              onChanged: (value) {
                debugPrint('formatted: $value'); // Rp 1.000
                // Untuk nilai asli (angka):
                final rawValue =
                    value.replaceAll('.', '').replaceAll('Rp', '').trim();
                debugPrint('raw number: $rawValue');
              },
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'Input Option',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black87,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 10),
            SelectOptions(
              selectedOption: selectedOption,
              optiones: dummyOptions,
              onOptionSelected: (branch) {
                setState(() {
                  selectedOption = branch;
                });
              },
            ),
            const SizedBox(height: 10),
            CheckboxField(
              label: 'Persetujuan',
              title: 'Saya setuju dengan syarat & ketentuan',
              value: isChecked,
              onChanged: (val) {
                setState(() {
                  isChecked = val ?? false;
                });
              },
            ),
            const SizedBox(height: 10),
            SwitchField(
              label: 'Pengaturan',
              title: 'Aktifkan notifikasi',
              value: isSwitched,
              onChanged: (val) {
                setState(() {
                  isSwitched = val;
                });
              },
            ),
            Column(
              children: [
                RadioListTile<int>(
                  title: const Text('Opsi 1'),
                  value: 1,
                  groupValue: selectedValue,
                  onChanged: (value) {
                    setState(() {
                      selectedValue = value;
                    });
                  },
                ),
                RadioListTile<int>(
                  title: const Text('Opsi 2'),
                  value: 2,
                  groupValue: selectedValue,
                  onChanged: (value) {
                    setState(() {
                      selectedValue = value;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
