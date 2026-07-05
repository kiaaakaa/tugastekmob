import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QR Code App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QR Code Generator & Scanner"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GeneratePage(),
                  ),
                );
              },
              child: const Text("Generate QR Code"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ScanPage(),
                  ),
                );
              },
              child: const Text("Scan QR Code"),
            ),

          ],
        ),
      ),
    );
  }
}

class GeneratePage extends StatefulWidget {
  const GeneratePage({super.key});

  @override
  State<GeneratePage> createState() => _GeneratePageState();
}

class _GeneratePageState extends State<GeneratePage> {

  final TextEditingController controller = TextEditingController();

  String data = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generate QR Code"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Masukkan Teks",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: (){
                setState(() {
                  data = controller.text;
                });
              },
              child: const Text("Generate"),
            ),

            const SizedBox(height: 20),

            if(data.isNotEmpty)
              QrImageView(
                data: data,
                size: 250,
              ),

          ],
        ),
      ),
    );
  }
}

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {

  String result = "Belum ada hasil";

  bool scanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan QR Code"),
      ),
      body: Column(
        children: [

          Expanded(
            flex: 4,
            child: MobileScanner(
              onDetect: (capture){

                if(scanned) return;

                final barcode = capture.barcodes.first;

                setState(() {
                  scanned = true;
                  result = barcode.rawValue ?? "Tidak ada data";
                });
              },
            ),
          ),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 15),

                ElevatedButton(
                  onPressed: (){
                    setState(() {
                      scanned = false;
                      result = "Belum ada hasil";
                    });
                  },
                  child: const Text("Scan Lagi"),
                )

              ],
            ),
          )

        ],
      ),
    );
  }
}