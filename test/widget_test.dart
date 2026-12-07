import 'package:flutter_test/flutter_test.dart';
import 'package:petshop/core/utils/format_utils.dart';

void main() {
  test('formatPrice shows two decimals', () {
    expect(formatPrice(10), 'S/ 10.00');
  });
}
