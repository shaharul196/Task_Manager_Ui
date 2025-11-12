import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:task_manager_app_01/data/models/task_count_status_model.dart';
import 'package:task_manager_app_01/data/utils.dart';
import 'package:task_manager_app_01/ui/controller/auth_controller.dart';
import 'package:task_manager_app_01/ui/screens/add_new_task_screen.dart';
import 'package:task_manager_app_01/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:task_manager_app_01/ui/widgets/snackbar_message.dart';
import '../../data/models/task_model.dart';
import '../widgets/task_card.dart';
import '../widgets/task_count_summary_card.dart';
import 'package:http/http.dart' as http;

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});

  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  bool _getStatusCountInProgress = false;
  List<TaskStatusCountModel> _statusCountList = [];

  bool get getStatusCountInProgress => _getStatusCountInProgress;

  List<TaskStatusCountModel> get statusCountList => _statusCountList;

  bool _getNewTaskInProgress = false;
  List<TaskModel> _newTaskList = [];

  bool get getNewTaskInProgress => _getNewTaskInProgress;
  List<TaskModel> get newTaskList => _newTaskList;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // await AuthController.getUserData();
      debugPrint('Token loaded: =====${AuthController.accessToken}=====');
      _taskStatusCount();
      _getNewTask();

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
            SizedBox(
              height: 100,
              child: Visibility(
                visible: _getStatusCountInProgress == false,
                replacement: CenteredCircularProgressIndicator(),
                child: ListView.separated(
                  itemCount: statusCountList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return TaskCountSummaryCard(
                      title: _statusCountList[index].id,
                      count: _statusCountList[index].count,
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(width: 4),
                ),
              ),
            ),
            SizedBox(height: 8),
            Expanded(
              child: Visibility(
                visible: _getNewTaskInProgress == false,
                replacement: CenteredCircularProgressIndicator(),
                child: _newTaskList.isEmpty
                    ? Center(child: Text('No new task data found'))
                    : ListView.builder(
                        itemCount: _newTaskList.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            taskType: TaskType.tNew,
                            taskModel: _newTaskList[index],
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

  Future<void> _taskStatusCount() async {
    _getStatusCountInProgress = true;
    if (mounted) {
      setState(() {});
    }

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'token': AuthController.accessToken ?? '',
      // 'Authorization': 'Bearer ${AuthController.accessToken}',
    };

    final response = await http.get(
      Uri.parse(Url.taskStatusCountUrl),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);
      List<TaskStatusCountModel> list = [];
      for (var jsonData in decodedJson['data']) {
        list.add(TaskStatusCountModel.fromJson(jsonData));
        debugPrint('========${response.statusCode}========');
        debugPrint('========${response.body}========');
        debugPrint('Token:====${AuthController.accessToken}===');
      }
      _statusCountList = list;
    } else if (response.statusCode == 401) {
      debugPrint('========${response.statusCode}========');
      print(response.body);
      print(response.statusCode);
      if (mounted) {
        showSnackBarMessage(context, 'UnAuthorize message');
      }
    } else {
      if (mounted) {
        showSnackBarMessage(context, 'Something went wrong');
      }
      debugPrint('======this code ==${response.statusCode}========');
      debugPrint('========${response.body}========');
    }

    _getStatusCountInProgress = false;
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _getNewTask() async {
    _getNewTaskInProgress = true;
    setState(() {});

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'token': AuthController.accessToken ?? '',
      // 'Authorization': 'Bearer ${AuthController.accessToken}',
    };

    final response = await http.get(
      Uri.parse(Url.newTaskUrl),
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
      _newTaskList = list;
      // showSnackBarMessage(context, 'New task data successfully done');
    } else if (response.statusCode == 401) {
      showSnackBarMessage(context, 'UnAuthorize message');
      debugPrint('=====${response.statusCode}=====');
      debugPrint('=====${response.body}=====');
    } else {
      showSnackBarMessage(context, 'Something went wrong');
    }

    _getNewTaskInProgress = false;
    setState(() {});
  }
}
