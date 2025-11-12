import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_app_01/data/models/task_model.dart';
import 'package:task_manager_app_01/ui/screens/add_new_task_screen.dart';
import 'package:task_manager_app_01/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:task_manager_app_01/ui/widgets/snackbar_message.dart';
import 'package:task_manager_app_01/ui/widgets/task_card.dart';
import 'package:http/http.dart' as http;
import '../../data/utils.dart';
import '../controller/auth_controller.dart';

class ProgressTaskListScreen extends StatefulWidget {
  const ProgressTaskListScreen({super.key});

  @override
  State<ProgressTaskListScreen> createState() => _ProgressTaskListScreenState();
}

class _ProgressTaskListScreenState extends State<ProgressTaskListScreen> {
  bool _getInProgress = false;
  List<TaskModel> _progressList = [];

  bool get getInProgress => _getInProgress;
  List<TaskModel> get progressList => _progressList;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _progressTask();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            SizedBox(height: 16),
            Expanded(
              child: Visibility(
                visible: _getInProgress == false,
                replacement: CenteredCircularProgressIndicator(),
                child: _progressList.isEmpty
                    ? Center(child: Text('No progress data found'))
                    : ListView.builder(
                        itemCount: _progressList.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            taskType: TaskType.progress,
                            taskModel: _progressList[index],
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _onTapAddNewTaskButton();
        },
        child: Icon(Icons.add, size: 28),
      ),
    );
  }

  void _onTapAddNewTaskButton() {
    Navigator.pushNamed(context, AddNewTaskScreen.name);
  }

  Future<void> _progressTask() async {
    _getInProgress = true;
    setState(() {});

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'token': AuthController.accessToken ?? '',
      // 'Authorization': 'Bearer ${AuthController.accessToken}',
    };

    final response = await http.get(
      Uri.parse(Url.progressTaskUrl),
      headers: headers,
    );

    debugPrint('Progress API Status Code: ${response.statusCode}');
    debugPrint('Progress API Response: ${response.body}');

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);
      List<TaskModel> list = [];
      for (var jsonData in decodedJson['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _progressList = list;
      // showSnackBarMessage(context, 'Progress data successfully done');
    } else if (response.statusCode == 401) {
      showSnackBarMessage(context, 'UnAuthorize message');
      debugPrint('=====${response.statusCode}=====');
      debugPrint('=====${response.body}=====');
    } else {
      showSnackBarMessage(context, 'Something went wrong');
    }

    _getInProgress = false;
    setState(() {});
  }
}
