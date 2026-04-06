import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_helpers.dart';
import 'package:tesp_app/app/app_routes.dart';
import 'package:tesp_app/app/app_store.dart';
import 'package:tesp_app/widgets/editable_input.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  late final TextEditingController holderController;
  late final TextEditingController numberController;
  late final TextEditingController expiryController;
  late final TextEditingController cvcController;

  @override
  void initState() {
    super.initState();
    holderController = TextEditingController(text: appStore.cardHolder);
    numberController = TextEditingController(text: appStore.cardNumber);
    expiryController = TextEditingController(text: appStore.expiryDate);
    cvcController = TextEditingController(text: appStore.cvc);
  }

  @override
  void dispose() {
    holderController.dispose();
    numberController.dispose();
    expiryController.dispose();
    cvcController.dispose();
    super.dispose();
  }

  bool _isValidExpiry(String value) {
    return RegExp(r'^(0[1-9]|1[0-2])\/\d{2}$').hasMatch(value.trim());
  }

  bool _isValidCardNumber(String value) {
    final clean = value.replaceAll(RegExp(r'\s+'), '');
    return RegExp(r'^\d{12,19}$').hasMatch(clean);
  }

  bool _isValidCvc(String value) {
    return RegExp(r'^\d{3,4}$').hasMatch(value.trim());
  }

  void _submitPayment() {
    final holder = holderController.text.trim();
    final number = numberController.text.trim();
    final expiry = expiryController.text.trim();
    final cvc = cvcController.text.trim();

    if (holder.isEmpty || number.isEmpty || expiry.isEmpty || cvc.isEmpty) {
      showAppMessage(context, 'Please complete card information');
      return;
    }

    if (!_isValidCardNumber(number)) {
      showAppMessage(context, 'Invalid card number');
      return;
    }

    if (!_isValidExpiry(expiry)) {
      showAppMessage(context, 'Expiry must be MM/YY');
      return;
    }

    if (!_isValidCvc(cvc)) {
      showAppMessage(context, 'Invalid CVC');
      return;
    }

    appStore.updateCard(
      holder: holder,
      number: number,
      expiry: expiry,
      newCvc: cvc,
    );

    if (appStore.cartCount > 0) {
      final total = appStore.totalPrice.toStringAsFixed(2);
      appStore.completeOrder();

      showAppMessage(context, 'Payment success • $total €');
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.categories,
            (route) => false,
      );
      return;
    }

    showAppMessage(context, 'Card saved');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final buyingMode = appStore.cartCount > 0;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
          child: ListView(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    Icons.chevron_left,
                    color: textColor,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Credit / Debit card',
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 122,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFB99BEA),
                      Color(0xFFA9C6F8),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          CircleAvatar(
                            radius: 7,
                            backgroundColor: Color(0xFFFF7A1A),
                          ),
                          SizedBox(width: 4),
                          CircleAvatar(
                            radius: 7,
                            backgroundColor: Color(0xFFFFC744),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      numberController.text.isEmpty
                          ? '4747 4747 4747 4747'
                          : numberController.text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            holderController.text.isEmpty
                                ? 'ALEXANDRA SMITH'
                                : holderController.text.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Text(
                          expiryController.text.isEmpty
                              ? '07/21'
                              : expiryController.text,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Container(
                  width: 34,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2EDFF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.document_scanner_outlined,
                    size: 14,
                    color: subColor,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              EditableInput(
                label: 'Name on card',
                controller: holderController,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 10),
              EditableInput(
                label: 'Card number',
                controller: numberController,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: EditableInput(
                      label: 'Expiry date',
                      controller: expiryController,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: EditableInput(
                      label: 'CVC',
                      controller: cvcController,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              if (buyingMode) ...[
                const SizedBox(height: 16),
                Text(
                  'Total: ${appStore.totalPrice.toStringAsFixed(2)} €',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: FilledButton(
                  onPressed: _submitPayment,
                  style: FilledButton.styleFrom(
                    backgroundColor: greenColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    buyingMode ? 'PAY NOW' : 'USE THIS CARD',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}