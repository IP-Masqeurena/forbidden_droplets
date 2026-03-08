import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/fd_model.dart';
import '../services/auth_service.dart';
import '../services/fd_service.dart';

class AddFDScreen extends StatefulWidget {
  @override
  _AddFDScreenState createState() => _AddFDScreenState();
}

class _AddFDScreenState extends State<AddFDScreen> {

  final nameController = TextEditingController();
  final interestController = TextEditingController();

  String? selectedBank;
  int selectedDuration = 6;

  DateTime selectedDate = DateTime.now();

  final FDService fdService = FDService();
  final AuthService authService = AuthService();

  final List<String> banks = [
    "MayBank",
    "Public Bank",
    "Ambank",
    "HongLeong Bank",
    "RHB",
    "BSN",
    "Islamic Bank",
    "Agro Bank",
    "Alliance",
    "HSBC",
    "OCBC",
    "Standard Chartered"
  ];

  void saveFD() async {

    if (selectedBank == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a bank")),
      );
      return;
    }

    double interest = double.tryParse(interestController.text) ?? 0;

    FDModel fd = FDModel(
      id: '',
      name: nameController.text,
      bank: selectedBank!,
      date: selectedDate,
      interestRate: interest,
      duration: selectedDuration,
    );

    await fdService.addFD(authService.currentUser!.uid, fd);

    Navigator.pop(context);
  }

  void showDurationPicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 250,
        color: Colors.white,
        child: Column(
          children: [

            Container(
              height: 40,
              alignment: Alignment.centerRight,
              child: TextButton(
                child: const Text("Done"),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            Expanded(
              child: CupertinoPicker(
                itemExtent: 40,
                scrollController: FixedExtentScrollController(
                  initialItem: selectedDuration - 1,
                ),
                onSelectedItemChanged: (index) {
                  setState(() {
                    selectedDuration = index + 1;
                  });
                },
                children: List.generate(
                  60,
                  (index) => Center(child: Text("${index + 1} months")),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Add Fixed Deposit")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [

            /// FD NAME
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "FD Name",
              ),
            ),

            const SizedBox(height: 20),

            /// BANK DROPDOWN
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Select Bank",
              ),
              value: selectedBank,
              items: banks.map((bank) {
                return DropdownMenuItem(
                  value: bank,
                  child: Text(bank),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedBank = value;
                });
              },
            ),

            const SizedBox(height: 20),

            /// INTEREST RATE
            TextField(
              controller: interestController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Interest Rate (%)",
              ),
            ),

            const SizedBox(height: 20),

            /// DURATION PICKER
            ListTile(
              title: const Text("Duration"),
              subtitle: Text("$selectedDuration months"),
              trailing: const Icon(Icons.arrow_drop_down),
              onTap: showDurationPicker,
            ),

            const SizedBox(height: 20),

            /// DATE PICKER
            ElevatedButton(
              child: const Text("Select Date"),
              onPressed: () async {

                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );

                if (picked != null) {
                  setState(() {
                    selectedDate = picked;
                  });
                }

              },
            ),

            const SizedBox(height: 30),

            /// SAVE BUTTON
            ElevatedButton(
              onPressed: saveFD,
              child: const Text("Save FD"),
            ),
          ],
        ),
      ),
    );
  }
}