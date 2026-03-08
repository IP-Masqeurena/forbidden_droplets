import 'package:flutter/material.dart';
import '../models/fd_model.dart';
import 'package:intl/intl.dart';

class FDDetailsCard extends StatelessWidget {
  final FDModel fd;

  const FDDetailsCard({required this.fd});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(fd.name,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Bank: ${fd.bank}"),
            Text("Interest Rate: ${fd.interestRate}%"),
            Text("Duration: ${fd.duration} months"),
            Text("Date: ${DateFormat.yMMMd().format(fd.date)}"),
          ],
        ),
      ),
    );
  }
}