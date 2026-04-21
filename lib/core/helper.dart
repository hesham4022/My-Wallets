import 'package:intl/intl.dart';

String toArabicDigits(String input) {
  const en = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const ar = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  for (int i = 0; i < en.length; i++) {
    input = input.replaceAll(en[i], ar[i]);
  }
  return input;
}

String formatCreatedAtArabic(String isoString) {
  final dt = DateTime.tryParse(isoString);
  if (dt == null) return 'تاريخ غير معروف';
  return toArabicDigits(DateFormat('d MMMM y', 'ar').format(dt));
}

String formatMoney(double value) {
  final formatter = NumberFormat('#,##0', 'en_US');
  final formatted = formatter.format(value);

  return '${toArabicDigits(formatted)} ج.م';
}

String formatTransactionDate(DateTime date) {
  return toArabicDigits(DateFormat('d MMMM y - h:mm a', 'ar').format(date));
}
