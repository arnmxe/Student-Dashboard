# Student Dashboard

A Flutter app that puts a student's day in one place: the next class, a task checklist, a weekly schedule and a profile card. Built with Material 3 and no third-party packages.

<!-- Add screenshots here, e.g.
<p>
  <img src="screenshots/home.png" width="240" />
  <img src="screenshots/schedule.png" width="240" />
  <img src="screenshots/profile.png" width="240" />
</p>
-->

## Features

**Home**
- A large "Next class" card showing the subject, time, room and professor
- A progress ring that tracks how many tasks you have finished
- A task list with due-date chips (red for today, yellow for tomorrow)
- Ticking a task strikes it through, then it collapses away after 2 seconds. Untick within that time to keep it.

**Schedule**
- Day tabs for Monday to Friday
- Each class has its own color and icon
- Tap a class to expand it. Room and professor details load after a short spinner, which simulates a network request.

**Profile**
- An ID-card style header with the student's initials
- A "Load student information" button that fetches details with a simulated delay

**General**
- Light and dark themes, following the system setting
- Tab state is preserved when you switch between pages (`IndexedStack`)

## Design

| Role | Value |
| --- | --- |
| Primary | Ink navy `#1B2A41` |
| Accent | Highlighter yellow `#F2B134` |
| Background | Cool paper white `#F5F6F8` |

The Next class card on Home is the one bold element. Everything else uses flat rounded panels through a single shared `Panel` widget.

## Getting started

### Requirements
- Flutter 3.22 or newer (Dart 3.4+)

### Run it

```bash
git clone https://github.com/<your-username>/student-dashboard.git
cd student-dashboard
flutter pub get
flutter run
```

If you are starting from a fresh project, create one with `flutter create student_dashboard` and replace `lib/main.dart` with the file from this repo.

## Project structure

The whole app lives in `lib/main.dart`, organized in sections:

| Section | What it contains |
| --- | --- |
| Theme | Light and dark `ThemeData`, plus per-subject colors and icons |
| Dummy data | `tasks`, `week` (class schedule) and `studentDetails` |
| Shared widgets | `Panel`, `PageTitle`, `SectionHeader` |
| Root shell | `NavigationBar` and the three pages |
| Home | `HomePage`, `TaskWidget` |
| Schedule | `SchedulePage`, `ScheduleTile` |
| Profile | `ProfilePage`, `StudentInfoSection` |

## Customizing

- **Change the data:** edit `tasks`, `week` and `studentDetails` near the top of `main.dart`.
- **Change the colors:** edit `_ink` and `_highlighter`, or the `_subjectColors` list.
- **Change the font:** add the `google_fonts` package and set a `textTheme` in `_buildTheme`.

## Notes

- All data is hard-coded dummy data. The 2-second delays stand in for real API calls.
- The "Next class" card always shows Monday's first class. Connecting it to the current day and time is a natural next step.

## Roadmap

- [ ] Pick the real next class from the current day and time
- [ ] Add and delete tasks
- [ ] Save tasks locally (for example with `shared_preferences`)
- [ ] Replace the dummy data with a backend or API

## License

MIT. See [LICENSE](LICENSE).
