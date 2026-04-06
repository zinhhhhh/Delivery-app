import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_helpers.dart';
import 'package:tesp_app/app/app_routes.dart';
import 'package:tesp_app/app/app_store.dart';
import 'package:tesp_app/widgets/bottom_bar.dart';
import 'package:tesp_app/widgets/delivery_option.dart';
import 'package:tesp_app/widgets/dialog_input.dart';
import 'package:tesp_app/widgets/info_card.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  Future<void> _editAddress() async {
    final name = TextEditingController(text: appStore.addressName);
    final line1 = TextEditingController(text: appStore.addressLine1);
    final line2 = TextEditingController(text: appStore.addressLine2);
    final line3 = TextEditingController(text: appStore.addressLine3);
    final line4 = TextEditingController(text: appStore.addressLine4);

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit address'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DialogInput(controller: name, hint: 'Name'),
                const SizedBox(height: 10),
                DialogInput(controller: line1, hint: 'Address line 1'),
                const SizedBox(height: 10),
                DialogInput(controller: line2, hint: 'City'),
                const SizedBox(height: 10),
                DialogInput(controller: line3, hint: 'Postal code'),
                const SizedBox(height: 10),
                DialogInput(controller: line4, hint: 'Country'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (name.text.trim().isEmpty ||
                    line1.text.trim().isEmpty ||
                    line2.text.trim().isEmpty ||
                    line3.text.trim().isEmpty ||
                    line4.text.trim().isEmpty) {
                  showAppMessage(context, 'Please complete the address');
                  return;
                }

                appStore.updateAddress(
                  name: name.text.trim(),
                  line1: line1.text.trim(),
                  line2: line2.text.trim(),
                  line3: line3.text.trim(),
                  line4: line4.text.trim(),
                );
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _onBackPressed() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.categories,
          (route) => false,
    );
  }

  void _continueCheckout() {
    if (appStore.cartCount == 0) {
      showAppMessage(context, 'Add items first');
      return;
    }

    if (!appStore.hasAddress) {
      showAppMessage(context, 'Delivery address is missing');
      return;
    }

    Navigator.pushNamed(context, AppRoutes.payment);
  }

  Widget _sectionLine({
    required IconData icon,
    required Widget child,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(
            icon,
            size: 16,
            color: const Color(0xFF9E93C4),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(child: child),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appStore,
      builder: (_, __) {
        return Scaffold(
          backgroundColor: bgColor,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 12),
              child: Column(
                children: [
                  SizedBox(
                    height: 28,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            onPressed: _onBackPressed,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: const Icon(
                              Icons.chevron_left,
                              color: textColor,
                              size: 20,
                            ),
                          ),
                        ),
                        const Text(
                          'Checkout',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InfoCard(
                            title: 'Payment method',
                            action: 'CHANGE',
                            onActionTap: () =>
                                Navigator.pushNamed(context, AppRoutes.payment),
                            child: _sectionLine(
                              icon: Icons.credit_card_outlined,
                              child: Text(
                                appStore.maskedCard,
                                style: const TextStyle(
                                  color: subColor,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          InfoCard(
                            title: 'Delivery address',
                            action: 'CHANGE',
                            onActionTap: _editAddress,
                            child: _sectionLine(
                              icon: Icons.location_on_outlined,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: appStore.fullAddress
                                    .split('\n')
                                    .map(
                                      (e) => Padding(
                                    padding:
                                    const EdgeInsets.only(bottom: 2),
                                    child: Text(
                                      e,
                                      style: const TextStyle(
                                        color: subColor,
                                        fontSize: 12,
                                        height: 1.35,
                                      ),
                                    ),
                                  ),
                                )
                                    .toList(),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          InfoCard(
                            title: 'Delivery options',
                            action: 'CHANGE',
                            onActionTap: () {},
                            child: Column(
                              children: [
                                DeliveryOption(
                                  title: 'I’ll pick it up myself',
                                  selected:
                                  appStore.deliveryMethod == 'Pickup',
                                  onTap: () => appStore.updateDelivery('Pickup'),
                                ),
                                DeliveryOption(
                                  title: 'By courier',
                                  selected:
                                  appStore.deliveryMethod == 'Courier',
                                  onTap: () =>
                                      appStore.updateDelivery('Courier'),
                                ),
                                DeliveryOption(
                                  title: 'By Drone',
                                  selected:
                                  appStore.deliveryMethod == 'By Drone',
                                  onTap: () =>
                                      appStore.updateDelivery('By Drone'),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          InfoCard(
                            title: 'Non-contact-delivery',
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: appStore.contactless
                                        ? const Color(0xFFEFE5FF)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: const Color(0xFFE8E1F7),
                                    ),
                                  ),
                                  child: Text(
                                    appStore.contactless ? 'Yes' : 'No',
                                    style: const TextStyle(
                                      color: accentColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Switch(
                                  value: appStore.contactless,
                                  activeThumbColor: accentColor,
                                  activeTrackColor:
                                  accentColor.withOpacity(.28),
                                  onChanged: appStore.updateContactless,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: FilledButton(
                      onPressed: _continueCheckout,
                      style: FilledButton.styleFrom(
                        backgroundColor: greenColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'CONTINUE TO PAYMENT',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const BottomBar(index: 1),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}