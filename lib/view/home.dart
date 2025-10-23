import 'package:flutter/material.dart';
import '../viewmodel/tasbih_control.dart'; // Pastikan path ini benar
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
      final TasbihController controller = Get.put(TasbihController());

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 199, 210, 145),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 2. Bungkus Text dengan Obx
              Obx(
                () => Text(
                  // Gunakan .round() jika counter-nya double, 
                  // atau langsung .value jika sudah int
                  '${controller.counter.value.round()}', 
                  style: const TextStyle(
                    fontSize: 250,
                  ),
                ),
              ),

              // 2. Bungkus LinearProgressIndicator dengan Obx
              Obx(
                () => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: LinearProgressIndicator(
                    // pastikan progress.value adalah 0-100
                    value: controller.progress.value / 100, 
                    backgroundColor: Colors.white54,
                    color: Colors.amberAccent.shade400,
                    minHeight: 15,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 75),

              // 3. Hubungkan onTap ke controller
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(50)),
                child: InkWell(
                  onTap: controller.incrementCounter, // Panggil fungsi
                  child: Container(
                    decoration: const BoxDecoration(color: Colors.white),
                    // Anda menambahkan padding di sini, bagus!
                    padding: const EdgeInsets.all(30), 
                    child: const Icon(
                      Icons.fingerprint,
                      size: 100,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // 3. Hubungkan onPressed ke controller
      floatingActionButton: FloatingActionButton(
        onPressed: controller.resetCounter, // Panggil fungsi
        backgroundColor: Colors.white,
        child: const Icon(Icons.refresh_outlined, color: Colors.black),
      ),
    );
  }
}