import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

final phoneMask = MaskTextInputFormatter(
  mask: '+998 ## ### ## ##',
  filter: {"#": RegExp(r'[0-9]')},
  type: MaskAutoCompletionType.lazy,
);
String phoneForServer(String input) {
  final digits = input.replaceAll(RegExp(r'\D'), '');
  if (digits.startsWith('998')) {
    return digits;
  }
  return '998$digits';
}
