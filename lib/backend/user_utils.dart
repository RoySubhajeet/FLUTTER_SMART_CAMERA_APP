


import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import 'backend.dart';


class UserUtils {




  static const int batchSize = 400;
  static const bool ENABLE_DEBUG = true;

  static DateFormat dateFormat = DateFormat('yyyy-MM-dd');

  static Future<void> recreateUserTasks(DocumentReference userRef, Map<String, dynamic> data) async {
    // userRef.updateData(data);
    await deleteScheduledTasksForUser(userRef);
    await createScheduledTasks(userRef, null);
  }

  static Future<void> deleteScheduledTasksForUser(DocumentReference userRef, {int batchSize = 200}) async {
    if (ENABLE_DEBUG) {
      debugPrint('deleteScheduledTasksByUser for user ${userRef.path}');
    }

    Query query = FirebaseFirestore.instance.collection('scheduled_tasks')
        .where('owner', isEqualTo: userRef)
        //.where('completed', isEqualTo: false)
        .orderBy(FieldPath.documentId)
        .limit(batchSize);

    while (await Future.microtask(() => deleteQueryBatch(query)) > 0);
  }

  static Future<void> deleteScheduledTasksForTask(DocumentReference taskRef) async {
    final query = FirebaseFirestore.instance.collection('scheduled_tasks')
        .where('task', isEqualTo: taskRef)
        .where('completed', isEqualTo: false)
        .orderBy(FieldPath.documentId)
        .limit(batchSize);

    while (await Future.microtask(() => deleteQueryBatch(query)) > 0);

    debugPrint('Batch of ScheduledTasks deleted');
  }


  static Future<int> deleteQueryBatch(Query query) async {
    final snapshot = await query.get();
    if (snapshot.docs.isEmpty) {
      return 0;
    }

    final batch = FirebaseFirestore.instance.batch();
    snapshot.docs.forEach((doc) {
      batch.delete(doc.reference);
    });
    await batch.commit();
    return snapshot.docs.length;
  }

  static Future<void> createScheduledTasksForUser(DocumentReference userRefFilter) async {
    await createScheduledTasks(userRefFilter, null);
  }

  /// Creates scheduled tasks for all users and tasks in the database which match the given filters.
  /// If filters are empty, all users and tasks will be processed.
  static Future<void> createScheduledTasks(DocumentReference? userRefFilter, DocumentReference? taskRefFilter) async {

    if (ENABLE_DEBUG) {
      debugPrint('createScheduledTasks - userFilter = ${userRefFilter?.path}, taskFilter = ${taskRefFilter?.path}');
    }

    // retrieve a list of matching UsersRecord objects from the database
    var users = await getUsers(userRefFilter);

    // retrieve a list of matching TasksRecord objects from the database
    var tasks = await getTasks(taskRefFilter);

    for (var user in users) {
      if (ENABLE_DEBUG) {
        debugPrint('createScheduledTasks for user ${user.email} | ${user.reference.path}');
      }

      // get the scheduled tasks for this user
      List<ScheduledTasksRecord> existingScheduledTasks = await getScheduledTasksByUser(user.reference);

      if (ENABLE_DEBUG) {
        debugPrint('found ${existingScheduledTasks.length} existing scheduled tasks for user ${user.email}');
      }

      // filter the list of tasks to only match those in the current user's program
      var filteredTasks = tasks.where((taskData) => taskData.program?.path == user.program?.path).toList();

      if (ENABLE_DEBUG) {
        debugPrint('found ${filteredTasks.length} tasks in the program of user ${user.email} (${user.program?.path})');
      }

      WriteBatch batch = FirebaseFirestore.instance.batch();
      int batchLength = 0;
      for (var taskData in filteredTasks) {
        var newScheduledTasks = await createScheduledTask(user: user, task: taskData, existingScheduledTasks: existingScheduledTasks, batch: batch);

        for (int i = 0; i < newScheduledTasks.length; i ++)
        {
          var newScheduledTaskData = newScheduledTasks[i];

          DocumentReference newScheduledTaskRef = FirebaseFirestore.instance.collection('scheduled_tasks').doc();
          batch.set(newScheduledTaskRef, newScheduledTaskData);
          batchLength ++;

          if (batchLength > batchSize) {
            await batch.commit();
            batch = FirebaseFirestore.instance.batch();
            batchLength = 0;
          }
        }
      }
      await batch.commit();
    }
  }

  /// Create scheduled tasks for a single user and task.
  /// Returns a list of the new ScheduledTasksRecord objects created.
  static Future<List<Map<String,dynamic>>> createScheduledTask({
    required UsersRecord user,
    required TasksRecord task,
    required List<ScheduledTasksRecord> existingScheduledTasks,
    required WriteBatch batch
  }) async {
    List<Map<String,dynamic>> results = [];

    // Implement the logic the same way as you did in the Cloud Function
    // For example:
    if (ENABLE_DEBUG) {
      debugPrint('createScheduledTask: ${user.email} | ${task.reference.path} (${task.title})');
    }


    int nDaysAfterStartEventToBegin = task.nDaysAfterStartEventToBegin;

    // set taskStartDate
    DateTime taskStartDate = DateTime.now();
    taskStartDate = DateTime.fromMillisecondsSinceEpoch(user.programStartDate!.millisecondsSinceEpoch + nDaysAfterStartEventToBegin * 24 * 60 * 60 * 1000);

    DateTime taskEndDate = taskStartDate;
    taskEndDate = user.programStartDate!.add(Duration(days: task.nDaysAfterEndEventToFinish ?? 0));
    // set taskEndDate

    // set nDaysToSkip
    var nDaysToSkip = 1;



    // iterate through all the days between the start and end of the task, and create a scheduled task for each day
    // but first, check if a scheduled task already exists for that day

    for (DateTime currentDate = taskStartDate; currentDate.isBefore(taskEndDate) || currentDate.isAtSameMomentAs(taskEndDate); currentDate = currentDate.add(Duration(days: nDaysToSkip))) {

      if (ENABLE_DEBUG) {
        debugPrint('createScheduledTask: ${user.email} | ${task.reference.path} (${task.title}) | ${dateFormat.format(currentDate)}');
      }

      var alreadyExists = false;
      // if the user already has this task scheduled, don't create a second copy
      for (var i = 0; i < existingScheduledTasks.length; i++) {
        var t = existingScheduledTasks[i];
        if (t.task == task.reference && dateFormat.format(t.dueDate!) == dateFormat.format(currentDate)) {
          alreadyExists = true;
          if (ENABLE_DEBUG) {
            debugPrint('createScheduledTask task already exists - not creating another: ${t.task} === ${task.reference}');
          }
        }
      }

      if (!alreadyExists) {
        // DocumentReference newScheduledTaskRef = FirebaseFirestore.instance.collection('scheduled_tasks').doc();

        final newScheduledTaskData = createScheduledTasksRecordData(
          owner: user.reference,
          task: task.reference,
          dueDate: currentDate,
          completed: false,
          title: task.title,
          //sortOrder: task.sortOrder,
          // exerciseTargetReps: task.targetReps,
          // exerciseTargetSets: task.targetSets,
          // exerciseHoldTime:task.holdTime,
          //exerciseTargetJointAngle: task.targetAngle,
          content_ref: task.content_ref,
          //article: task.article,
          //route: task.route,
          taskType: task.taskType,
          // isTimeBound: task.isTimeBound,
        );

        results.add(newScheduledTaskData);

        // add by batch
        // batch.set(newScheduledTaskRef, newScheduledTaskData);
        // nAddedRecords++;
        //
        // if (nAddedRecords >= batchSize) {
        //   await batch.commit();
        //   batch = FirebaseFirestore.instance.batch();
        //   nAddedRecords = 0;
        // }
      }

      //if (task.frequency?.toLowerCase() == TASK_FREQUENCY_ONCE_ONLY) {
        break;
      //}
    }

    // if (nAddedRecords > 0) {
    //   await batch.commit();
    // }

    return results;
  }

  static Future<List<UsersRecord>> getUsers(DocumentReference<Object?>? userRefFilter) async {
    List<UsersRecord> users = [];
    if (userRefFilter != null) {
      users = await queryUsersRecordOnce(
        queryBuilder: (usersRecord) => usersRecord.where('__name__', isEqualTo: userRefFilter.id),
        singleRecord: true,
      );
    }
    else {
      users = await queryUsersRecordOnce(singleRecord: false);
    }

    return users;
  }

  static Future<List<TasksRecord>> getTasks(DocumentReference<Object?>? taskRefFilter) async {
    List<TasksRecord> tasks = [];
    if (taskRefFilter != null) {
      tasks = await queryTasksRecordOnce(
        queryBuilder: (tasksRecord) => tasksRecord.where('__name__', isEqualTo: taskRefFilter.id),
        singleRecord: true,
      );
    }
    else {
      tasks = await queryTasksRecordOnce(singleRecord: false);
    }

    return tasks;
  }

  static Future<List<ScheduledTasksRecord>> getScheduledTasksByUser(DocumentReference<Object?> ownerRef) async {
    List<ScheduledTasksRecord> scheduledTasks = await queryScheduledTasksRecordOnce(
      queryBuilder: (scheduledTasksRecord) => scheduledTasksRecord.where('owner', isEqualTo: ownerRef),
      singleRecord: false,
    );

    return scheduledTasks;
  }

  // static Future<void> deleteUserRecord(String uId) async {
  //   if (ENABLE_DEBUG) {
  //     debugPrint('delete user data for user ${uId}');
  //   }
  //   try {
  //     await FirebaseFirestore.instance.collection('users').doc(uId).delete();
  //   }catch(e){
  //     print('Error deleting user data : $e');
  //   }
  // }
}
