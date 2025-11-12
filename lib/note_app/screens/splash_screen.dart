import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app_01/note_app/controller/information_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _quantityTEController = TextEditingController();
  final InformationController _informationController = InformationController();
  List<String> list = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Node app'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: _nameTEController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Product Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 8),
            TextFormField(
              controller: _quantityTEController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Product quantity',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                addData();
              },
              child: Text('save'),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(list[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void addData() async {
    if (_nameTEController.text.isEmpty || _quantityTEController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please fill up data')));
      return;
    }
    list.addAll([_nameTEController.text, _quantityTEController.text]);
    setState(() {});
    await _informationController.setData(list);
    _nameTEController.clear();
    _quantityTEController.clear();
  }

  Future<void> loadData() async {
    await _informationController.getData();
    list = _informationController.list;
    setState(() {});


    // TODO aro onnovabe data get ba load kora
    // list= await _informationController.getDataAnother();
    // setState(() {});

  }
}
