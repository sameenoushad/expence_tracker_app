import 'package:expence_app/controllars/TransactionControllar.dart';
import 'package:expence_app/utils/pdf_export.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onLogout;

  const HomeAppBar({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<TransactionController>(); // Controller find karo

    return AppBar(
      backgroundColor: Colors.deepPurple, // 👈 premium look
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.3),
      centerTitle: false,
      title: const Text(
        "💳 E-Wallet",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          letterSpacing: 1.2,
        ),
      ),
      actions: [
        // Download Invoice Button
        TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          onPressed: () async {
            await exportTransactionsToPdf(c.transactions);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("✅ Invoice saved & share dialog opened"),
                backgroundColor: Colors.green,
              ),
            );
          },
          icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
          label: const Text(
            "Invoice",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),

        // Logout Icon
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.white),
          tooltip: "Logout",
          onPressed: onLogout,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
