T shortenNumber<T extends Object>(
    num number, {
      bool roundDecimals = false,
    }) {
  if (number < 10000) {
    if (T == String) {
      return number.toStringAsFixed(0) as T;
    } else if (T == num || T == double || T == int) {
      return number as T;
    } else {
      throw ArgumentError('shortenNumber<$T> only works for String or num');
    }
  }

  const units = [
    {'value': 1e24, 'suffix': 'septln'},
    {'value': 1e21, 'suffix': 'sekstln'},
    {'value': 1e18, 'suffix': 'kvintln'},
    {'value': 1e15, 'suffix': 'kvadrln'},
    {'value': 1e12, 'suffix': 'trln'},
    {'value': 1e9, 'suffix': 'mlrd'},
    {'value': 1e6, 'suffix': 'mln'},
    {'value': 1e3, 'suffix': 'ming'},
  ];

  for (final unit in units) {
    final value = (unit['value'] ?? 0) as double;
    final suffix = (unit['suffix'] ?? '') as String;

    if (number >= value) {
      final divided = number / value;
      num roundedValue;

      if (roundDecimals && divided < 100) {
        roundedValue = double.parse(divided.toStringAsFixed(1));
      } else {
        roundedValue = divided.round();
      }

      if (T == String) {
        return '$roundedValue $suffix' as T;
      } else if (T == num || T == double || T == int) {
        return roundedValue as T;
      } else {
        throw ArgumentError('shortenNumber<$T> only works for String or num');
      }
    }
  }

  if (T == String) {
    return number.toStringAsFixed(0) as T;
  } else if (T == num || T == double || T == int) {
    return number as T;
  } else {
    throw ArgumentError('shortenNumber<$T> only works for String or num');
  }
}
