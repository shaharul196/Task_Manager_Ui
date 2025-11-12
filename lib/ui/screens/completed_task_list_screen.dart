import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:task_manager_app_01/ui/screens/add_new_task_screen.dart';
import 'package:task_manager_app_01/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:task_manager_app_01/ui/widgets/task_card.dart';
import '../../data/models/task_model.dart';
import '../../data/utils.dart';
import '../controller/auth_controller.dart';
import '../widgets/snackbar_message.dart';
import 'package:http/http.dart' as http;

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() =>
      _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  bool _getCompletedTaskInProgress = false;
  List<TaskModel> _completedTaskList = [];

  bool get getCompletedTaskInProgress => _getCompletedTaskInProgress;
  List<TaskModel> get completedTaskList => _completedTaskList;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getCompletedTask();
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
                visible: _getCompletedTaskInProgress == false,
                replacement: CenteredCircularProgressIndicator(),
                child: _completedTaskList.isEmpty
                    ? Center(child: Text('No completed task found'))
                    : ListView.builder(
                        itemCount: _completedTaskList.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            taskType: TaskType.completed,
                            taskModel: _completedTaskList[index],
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

  Future<void> _getCompletedTask() async {
    _getCompletedTaskInProgress = true;
    setState(() {});

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'token': AuthController.accessToken ?? '',
      // 'Authorization': 'Bearer ${AuthController.accessToken}',
    };

    final response = await http.get(
      Uri.parse(Url.completedTaskUrl),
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
      _completedTaskList = list;
    } else if (response.statusCode == 401) {
      showSnackBarMessage(context, 'UnAuthorize message');
      debugPrint('=====${response.statusCode}=====');
      debugPrint('=====${response.body}=====');
    } else {
      showSnackBarMessage(context, 'Something went wrong');
    }

    _getCompletedTaskInProgress = false;
    setState(() {});
  }

  void _onTapAddNewTaskButton() {
    Navigator.pushNamed(context, AddNewTaskScreen.name);
  }
}
