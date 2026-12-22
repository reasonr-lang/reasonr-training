# reasonr-training

A ReasonR module: the training of a product's people ([plan 0045](https://github.com/reasonr-lang/reasonr-compiler/blob/main/docs/plans/0045-adoption.md), stage T1). Bounded context `Training` keeps:

| | What it is |
|---|---|
| `Course` | a course of the product's model (`course "Name" (role)`): its role and its lessons in order, published by the lessons' runner |
| `Trainee` | a person of the product taking the lessons: their team, the lessons they passed and the apps' tours they took |
| `Attempt` | an attempt at a lesson or an exam: passed or not, the mistakes, when |
| `Exam` | a course's exam questions, which the model makes (`reasonr training questions`): their choices, the right answers, the share that passes |
| `Sitting` | a trainee's sitting of an exam's questions: answered by number, graded when finished; a pass counts in the trainee's exams |

Screens: `MyTraining` (a trainee's lessons passed, exams, sittings and attempts), `Exams`, `ExamScreen` and `SittingScreen` (a course's questions, a sitting answered and finished), `TeamTraining` and `TraineeTraining` (a manager's view of who is ready), `Courses`. The role `trainingAdmin` manages; the role `trainer` is the lessons' runner (`reasonrd test --driver manual --lessons`), which publishes the courses and their exams and records each attempt.

An exam has two parts (plan 0045, T2): the course's lessons taken without their hints and against the clock (`reasonrd test --driver manual --lessons --exam`, recorded as exam attempts), and the questions the model makes, answered in a sitting. A trainee is ready for a course when both are passed.

## Embedding

```yaml
# reasonr.yaml of the product
requires:
  github.com/reasonr-lang/reasonr-training: v0.7.11
```

A person signed in through the authentication module ([reasonr-auth](https://github.com/reasonr-lang/reasonr-auth)) is a trainee with the same id (`actor Trainee = Auth.User`, the module's own ACL). The product's apps show the module's screens, and keep their tours' progress here (compiler plan 0059, R4) with `TourProgress` beside the menu: a tour taken or skipped does not start again on another device, and the team's training shows it.

```rr
@title("Fareline Driver") @language(en)
app(Auth.User, Drivers.Driver) Driver
  TourProgress(progress: Training.Trainee.MyTours, done: done, skipped: skipped, finish: Training.Trainee.FinishTour)
  Menu
    Duty
```

```sh
make tools check
```
