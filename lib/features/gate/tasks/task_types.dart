enum TaskType {
  mathQuiz,
  breathing60,
  pushups,
}

TaskType taskTypeFromString(String value) {
  switch (value) {
    case 'mathQuiz':
      return TaskType.mathQuiz;
    case 'breathing60':
      return TaskType.breathing60;
    case 'pushups':
      return TaskType.pushups;
    default:
      return TaskType.mathQuiz;
  }
}

String taskTypeToString(TaskType type) {
  switch (type) {
    case TaskType.mathQuiz:
      return 'mathQuiz';
    case TaskType.breathing60:
      return 'breathing60';
    case TaskType.pushups:
      return 'pushups';
  }
}
