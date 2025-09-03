import 'package:flutter_test/flutter_test.dart';
import 'package:focus_application/features/gate/tasks/math_quiz_task.dart';
import 'package:focus_application/features/gate/tasks/task_base.dart';

void main() {
  test('TaskConfig defaults', () {
    const c = TaskConfig();
    expect(c.reps, 10);
    expect(c.seconds, 60);
    expect(c.difficulty, 1);
  });

  testWidgets('MathQuizTask can be instantiated', (tester) async {
    final t = MathQuizTask();
    expect(t, isNotNull);
  });
}


