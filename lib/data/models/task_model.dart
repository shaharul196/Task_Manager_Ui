class TaskModel {
  final String id;
  final String title;
  final String description;
  final String status;
  final String createdDate;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createdDate,
  });

  factory TaskModel.fromJson(Map<String, dynamic> jsonData) {
    return TaskModel(
        id: jsonData['_id'],
        title: jsonData['title'],
        description: jsonData['description'],
        status: jsonData['status'],
        createdDate: jsonData['createdDate'],
    );
  }

// {
// "_id": "673cc6cdea7d73dfecf573e9",
// "title": "A",
// "description": "v",
// "status": "Completed",
// "email": "email@gmail.com",
// "createdDate": "2024-11-01T12:20:25.564Z"
// },
}
