import 'package:expence_app/controllars/TransactionControllar.dart';
import 'package:expence_app/models/Transactionmodels.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddTransactionPage extends StatelessWidget {
  final TransactionController c = Get.find();

  // Controllers
  final titleController = TextEditingController();
  final noteController = TextEditingController();
  final amountController = TextEditingController();

  // Reactive variables
  final RxString selectedMonth = "January".obs;
  final RxBool isIncome = true.obs;

  final bool isEdit;
  final TransactionModel? transaction;
  final int? index;

  final months = const [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  AddTransactionPage({
    super.key,
    this.isEdit = false,
    this.transaction,
    this.index,
  }) {
    // agar edit mode hai to purane values fill kardo
    if (isEdit && transaction != null) {
      titleController.text = transaction!.title;
      noteController.text = transaction!.note;
      amountController.text = transaction!.amount.abs().toString();
      selectedMonth.value = transaction!.month;
      isIncome.value = transaction!.amount >= 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(isEdit ? "Edit Transaction" : "Add Transaction"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTextField(titleController, "Title", Icons.title),
            _gap(),
            _buildTextField(noteController, "Note", Icons.note),
            _gap(),

            // Month Dropdown
            Obx(
              () => DropdownButtonFormField<String>(
                value: selectedMonth.value,
                decoration: InputDecoration(
                  labelText: "Select Month",
                  prefixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                items: months.map((m) {
                  return DropdownMenuItem(value: m, child: Text(m));
                }).toList(),
                onChanged: (val) {
                  if (val != null) selectedMonth.value = val;
                },
              ),
            ),
            _gap(),

            // Income / Expense Toggle
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isIncome.value
                            ? Colors.green
                            : Colors.grey[400],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      onPressed: () => isIncome.value = true,
                      icon: const Icon(Icons.arrow_downward),
                      label: const Text("Income"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !isIncome.value
                            ? Colors.red
                            : Colors.grey[400],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      onPressed: () => isIncome.value = false,
                      icon: const Icon(Icons.arrow_upward),
                      label: const Text("Expense"),
                    ),
                  ),
                ],
              ),
            ),
            _gap(),

            _buildTextField(
              amountController,
              "Amount",
              Icons.currency_rupee,
              keyboard: TextInputType.number,
            ),
            _gap(),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  final title = titleController.text.trim();
                  final note = noteController.text.trim();
                  final amount =
                      double.tryParse(amountController.text.trim()) ?? 0;

                  if (title.isEmpty || amount == 0) {
                    Get.snackbar("Error", "Please fill all fields properly",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.red[100],
                        colorText: Colors.black);
                    return;
                  }

                  final finalAmount =
                      isIncome.value ? amount : -amount;

                  if (isEdit && index != null) {
                    // ✅ update transaction
                    final updated = TransactionModel(
                      title: title,
                      amount: finalAmount,
                      date: transaction!.date,
                      note: note,
                      month: selectedMonth.value, type: '',
                    );
                    c.editTransaction(index!, updated);

                    Get.back();
                    Get.snackbar("Updated", "Transaction updated successfully",
                        backgroundColor: Colors.green[100],
                        colorText: Colors.black);
                  } else {
                    // ✅ add new transaction
                    c.addTransaction(
                      TransactionModel(
                        title: title,
                        amount: finalAmount,
                        date: DateTime.now(),
                        note: note,
                        month: selectedMonth.value, type: '',
                      ),
                    );

                    Get.back();
                    Get.snackbar("Added", "Transaction added successfully",
                        backgroundColor: Colors.green[100],
                        colorText: Colors.black);
                  }
                },
                child: Text(
                  isEdit ? "Update Transaction" : "Save Transaction",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Custom TextField Builder
  Widget _buildTextField(TextEditingController controller, String label,
      IconData icon,
      {TextInputType keyboard = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  /// Spacing widget
  Widget _gap() => const SizedBox(height: 16);
}
