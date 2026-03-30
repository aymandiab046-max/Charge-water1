import 'package:flutter/material.dart';

class PaymentMethodItem extends StatelessWidget {

  final String value;
  final String title;
  final IconData icon;
  final Color iconColor;
  final String selectedValue;
  final Function(String) onTap;

  const PaymentMethodItem({
    super.key,
    required this.value,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.selectedValue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    bool isSelected = value == selectedValue;

    return InkWell(
      onTap: () => onTap(value),

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),

          border: Border.all(
            color: isSelected
                ? iconColor
                : Colors.transparent,
          ),
        ),

        child: Row(
          children: [

            Icon(icon, color: iconColor),

            const SizedBox(width: 15),

            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(),

            if (isSelected)
              Icon(
                Icons.check_circle,
                color: iconColor,
              )
          ],
        ),
      ),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:flutter_graduation/widgets/amount_section.dart';


// class PaymentSection extends StatelessWidget {
//   final String paymentMethod;
//   final Function(String) onSelectPayment;

//   const PaymentSection({super.key, required this.paymentMethod, required this.onSelectPayment});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const SectionHeader(title: 'وسيلة الدفع', icon: Icons.payment_rounded, color: Colors.orange),
//         const SizedBox(height: 15),
//         PaymentMethodItem(value: 'visa', title: 'فيزا / ماستر كارد', icon: Icons.credit_card, iconColor: Colors.blue, paymentMethod: paymentMethod, onSelectPayment: onSelectPayment),
//         PaymentMethodItem(value: 'fawry', title: 'خدمة فوري', icon: Icons.account_balance_outlined, iconColor: Colors.amber, paymentMethod: paymentMethod, onSelectPayment: onSelectPayment),
//         PaymentMethodItem(value: 'cash', title: 'محفظة إلكترونية', icon: Icons.vibration, iconColor: Colors.redAccent, paymentMethod: paymentMethod, onSelectPayment: onSelectPayment),
//       ],
//     );
//   }
// }

// class PaymentMethodItem extends StatelessWidget {
//   final String value;
//   final String title;
//   final IconData icon;
//   final Color iconColor;
//   final String paymentMethod;
//   final Function(String) onSelectPayment;

//   const PaymentMethodItem({super.key, required this.value, required this.title, required this.icon, required this.iconColor, required this.paymentMethod, required this.onSelectPayment});

//   @override
//   Widget build(BuildContext context) {
//     bool isSelected = paymentMethod == value;
//     return InkWell(
//       onTap: () => onSelectPayment(value),
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 5),
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.white.withOpacity(0.8) : Colors.transparent,
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(color: isSelected ? iconColor : Colors.transparent),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: iconColor),
//             const SizedBox(width: 15),
//             Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
//             const Spacer(),
//             if (isSelected) Icon(Icons.check_circle, color: iconColor),
//           ],
//         ),
//       ),
//     );
//   }
// }