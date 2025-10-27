import 'dart:math';

import 'constant_api.dart';

final Random _rng = Random();

Future<String> generate(String prompt) async {
  final delayMs = 2000 + _rng.nextInt(1000);
  await Future.delayed(Duration(milliseconds: delayMs));


  final shouldFail = _rng.nextInt(2) == 0; // 50%
  if (shouldFail) {
    throw Exception('Failed to generate image. Please try again.');
  }

  if (imageUrls.isEmpty) throw Exception('No images available.');
  return imageUrls[_rng.nextInt(imageUrls.length)];
}

