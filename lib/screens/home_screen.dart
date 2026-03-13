import 'package:flutter/material.dart';
import '../services/random_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<int>? _randomNumberFuture;
  final List<int> _historyList = [];

  void _randomize() {
    // Create a new Future when the button is pressed
    final future = RandomService.generateRandomNumber();

    setState(() {
      _randomNumberFuture = future;
    });

    // Use .then() to update history once the Future completes successfully
    // This avoids an infinite loop because .insert is not inside the builder [cite: 37]
    future.then((value) {
      setState(() {
        // Insert the newest number at the top of the List [cite: 36]
        _historyList.insert(0, value);
      });
    }).catchError((error) {
      // No action required here; let FutureBuilder display the error on the UI
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Number 1-100'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Latest Number',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // พื้นที่ด้านบนสำหรับ FutureBuilder [cite: 21]
            _buildFutureBuilderArea(),
            const SizedBox(height: 16),
            const Divider(),
            const Text(
              'History',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // พื้นที่ด้านล่างสำหรับประวัติการสุ่ม (ListView) [cite: 30]
            Expanded(
              child: _buildHistoryList(),
            ),
          ],
        ),
      ),
      // ปุ่มสำหรับกดสุ่มตัวเลข [cite: 21] (อิงตามภาพตัวอย่างที่เป็นไอคอน ?)
      floatingActionButton: FloatingActionButton(
        onPressed: _randomize,
        tooltip: 'สุ่มตัวเลข',
        child: const Icon(Icons.question_mark),
      ),
    );
  }

  // ส่วนของ FutureBuilder จัดการ Loading, Error, Success [cite: 8]
  Widget _buildFutureBuilderArea() {
    if (_randomNumberFuture == null) {
      return const SizedBox(
        height: 100,
        child: Center(
          child: Text('No Data', style: TextStyle(color: Colors.grey)),
        ),
      );
    }

    return FutureBuilder<int>(
      future: _randomNumberFuture,
      builder: (context, snapshot) {
        // สถานะ Loading [cite: 22]
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('กำลังสุ่มตัวเลข...'),
              ],
            ),
          );
        }
        // สถานะ Error [cite: 23]
        else if (snapshot.hasError) {
          return Container(
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${snapshot.error}'.replaceAll('Exception: ', ''),
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          );
        }
        // สถานะ Success [cite: 24]
        else if (snapshot.hasData) {
          return Container(
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'คุณสุ่มได้เลข: ${snapshot.data}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  // ส่วนของการแสดงประวัติการสุ่ม [cite: 28]
  Widget _buildHistoryList() {
    if (_historyList.isEmpty) {
      return const Center(child: Text('ยังไม่มีประวัติการสุ่ม'));
    }

    // ใช้ ListView.builder ในการแสดงรายการ [cite: 31]
    return ListView.builder(
      itemCount: _historyList.length,
      itemBuilder: (context, index) {
        // ภายใน List หุ้มด้วย Card [cite: 32]
        return Card(
          color: Colors.orange.shade100,
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 8),
          // ภายใน Card ใช้ ListTile และแสดงผลใน title [cite: 33]
          child: ListTile(
            title: Center(
              child: Text(
                '${_historyList[index]}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    );
  }
}
