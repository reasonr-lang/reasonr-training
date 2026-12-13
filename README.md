# reasonr-training

A ReasonR module: the training of a product's people ([plan 0045](https://github.com/tycheg/reasonr-compiler/blob/main/docs/plans/0045-adoption.md), stage T1). Bounded context `Training` keeps:

| | What it is |
|---|---|
| `Course` | a course of the product's model (`course "Name" (role)`): its role and its lessons in order, published by the lessons' runner |
| `Trainee` | a person of the product taking the lessons: their team and the lessons they passed |
| `Attempt` | an attempt at a lesson or an exam: passed or not, the mistakes, when |

Screens: `MyTraining` (a trainee's lessons passed and attempts), `TeamTraining` and `TraineeTraining` (a manager's view of who is ready), `Courses`. The role `trainingAdmin` manages; the role `trainer` is the lessons' runner (`reasonrd test --driver manual --lessons`), which publishes the courses and records each attempt.

## Embedding

```yaml
# reasonr.yaml of the product
requires:
  github.com/tycheg/reasonr-training: v0.7.5
```

The product's ACL makes its people trainees with their own ids, and its apps show the module's screens:

```rr
# contexts/Organization/acl/training.acl.rr
acl Training
  actor Staff = Training.Trainee
```

```sh
make tools check
```
