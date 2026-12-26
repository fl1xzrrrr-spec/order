String money(int value) {
  final text = value.toString().replaceAll(RegExp(r'\B(?=(\d{3})+(?!\d))'), ' ');
  return '$text ₽';
}
