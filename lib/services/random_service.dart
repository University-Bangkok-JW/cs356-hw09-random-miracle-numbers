import 'dart:math';

class RandomService {
  // Random number generator that follows the requirement [cite: 15]
  static Future<int> generateRandomNumber() async {
    // Simulate a 3-second delay [cite: 16]
    await Future.delayed(const Duration(seconds: 3));

    final random = Random();
    // Generate a number between 1 and 100 [cite: 17]
    int randomNumber = random.nextInt(100) + 1;

    // Simulate a 20% error chance (throw for numbers 1-20) [cite: 18, 19]
    if (randomNumber <= 20) {
      throw Exception('ระบบสุ่มขัดข้อง กรุณาลองใหม่');
    }

    // For the remaining 80%, return the random number normally [cite: 19]
    return randomNumber;
  }
}
