import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_app_01/data/utils.dart';
import 'package:task_manager_app_01/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:task_manager_app_01/ui/widgets/screen_background.dart';
import 'package:task_manager_app_01/ui/widgets/snackbar_message.dart';
import 'package:task_manager_app_01/ui/widgets/tm_app_bar.dart';
import 'package:http/http.dart' as http;
import '../controller/auth_controller.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  static const String name = 'add-new-task';

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _getAddNewTaskInProgress = false;

  bool get getAddNewTaskInProgress => _getAddNewTaskInProgress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 70),
                  Text(
                    'Add New Task',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _titleTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'Title'),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return "Enter your title";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionTEController,
                    decoration: InputDecoration(hintText: 'Description'),
                    maxLines: 8,
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return "Enter your description";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: _getAddNewTaskInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        _onTapSubmitButton();
                      },
                      child: Icon(Icons.arrow_circle_right_outlined, size: 24),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmitButton() {
    if (_formKey.currentState!.validate()) {
      // TODO Api call
      _getAddNewTask();
    }
  }

  Future<void> _getAddNewTask() async {
    _getAddNewTaskInProgress = true;
    setState(() {});

    Map<String, String> headers = {
      'content-Type': 'application/json',
      'token': AuthController.accessToken ?? '',

    };

    Map<String, String> responseBody = {
      "title": _titleTEController.text.trim(),
      "description": _descriptionTEController.text.trim(),
      "status": "New",
    };

    final response = await http.post(
      Uri.parse(Url.addNewTaskUrl),
      body: jsonEncode(responseBody),
      headers: headers,
    );

    if(response.statusCode == 200){
      showSnackBarMessage(context, 'Added to task');
      debugPrint('========${response.statusCode}========');
    }else if(response.statusCode == 401){
      showSnackBarMessage(context, 'Unauthorized. Please login again.');
      debugPrint('========${response.statusCode}========');
    }
    else{
      showSnackBarMessage(context, 'Something went wrong');
      debugPrint('===this code=====${response.statusCode}========');

    }
    _getAddNewTaskInProgress = false;
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    _titleTEController.dispose();
    _descriptionTEController.dispose();
  }
}
