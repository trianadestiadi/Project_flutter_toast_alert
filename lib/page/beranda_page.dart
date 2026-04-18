import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String) onSave;

  const BerandaPage({super.key, required this.onSave});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Beranda"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // FORM SUMMARY
              TextField(
                controller: summaryController,
                decoration: const InputDecoration(
                  labelText: "Summary",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              // FORM EXPERIENCE
              TextField(
                controller: experienceController,
                decoration: const InputDecoration(
                  labelText: "Experience",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              InkWell(
                onTap: () {
                  widget.onSave(
                    summaryController.text,
                    experienceController.text,
                  );

                  CherryToast.success(
                    title: const Text("Data berhasil disimpan"),
                  ).show(context);
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // DELETE
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Apakah kamu yakin?"),
                      content: const Text("Apakah kamu ingin menghapus data"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Batal"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);

                            CherryToast.error(
                              title: const Text("Berhasil menghapus data"),
                            ).show(context);
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Delete",
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // SHOW DIALOG
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("AlertDialog"),
                      content: const Text("Ini AlertDialog"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Tutup"),
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Show Dialog",
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
