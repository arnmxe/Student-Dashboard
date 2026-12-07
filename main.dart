import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// ------------------------------------------------------------------- THEME
// Palette: ink navy (primary), highlighter yellow (accent), cool paper white.
const _ink = Color(0xFF1B2A41);
const _highlighter = Color(0xFFF2B134);

ThemeData _buildTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final scheme = ColorScheme.fromSeed(seedColor: _ink, brightness: b).copyWith(
    primary: dark ? const Color(0xFFB8C7E6) : _ink,
    onPrimary: dark ? const Color(0xFF10192A) : Colors.white,
    surface: dark ? const Color(0xFF111418) : const Color(0xFFF5F6F8),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: dark ? const Color(0xFF181C22) : Colors.white,
      indicatorColor: _highlighter,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(color: selected ? _ink : null);
      }),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: const RootShell(),
    );
  }
}

// One color + icon per subject so a class looks the same everywhere.
const _subjectColors = [
  Color(0xFF3D6DCC),
  Color(0xFF1F9E89),
  Color(0xFF7A5AF8),
  Color(0xFFD6456B),
  Color(0xFFD98B0B),
];

Color subjectColor(String subject) {
  final sum = subject.codeUnits.fold<int>(0, (a, b) => a + b);
  return _subjectColors[sum % _subjectColors.length];
}

IconData subjectIcon(String subject) {
  final s = subject.toLowerCase();
  if (s.contains('mad')) return Icons.smartphone;
  if (s.contains('web')) return Icons.language;
  if (s.contains('database')) return Icons.storage_outlined;
  if (s.contains('network')) return Icons.lan_outlined;
  if (s.contains('physical')) return Icons.fitness_center;
  if (s.contains('filipino')) return Icons.menu_book_outlined;
  return Icons.school_outlined;
}

// ---------------------------------------------------------------- DUMMY DATA

class TaskData {
  final String title;
  final IconData icon;
  final String deadline;
  const TaskData(this.title, this.icon, this.deadline);
}

class ClassData {
  final String subject, time, room, prof;
  const ClassData(this.subject, this.time, this.room, this.prof);
}

const tasks = [
  TaskData('Quiz: Flutter widgets', Icons.quiz, 'Today'),
  TaskData('MAD 2 Assignment', Icons.assignment, 'Tomorrow'),
  TaskData('Activity: State management', Icons.edit_note, 'Wednesday'),
  TaskData('Web Systems Lab Report', Icons.assignment, 'Thursday'),
  TaskData('Database ERD Activity', Icons.edit_note, 'Friday'),
  TaskData('Networking Quiz 2', Icons.quiz, 'Next Monday'),
];

const week = <String, List<ClassData>>{
  'Mon': [
    ClassData('MAD 2', '7-10', 'Proglab 3', 'Sir Adrian'),
    ClassData('Web Systems', '1-3', 'Room 204', 'Ma\'am Reyes'),
    ClassData('Physical Education', '4-6', 'Gym', 'Coach Dante'),
  ],
  'Tue': [
    ClassData('Database Management', '9-12', 'Proglab 1', 'Sir Cruz'),
    ClassData('Filipino', '2-4', 'Room 108', 'Ma\'am Santos'),
  ],
  'Wed': [
    ClassData('MAD 2', '7-10', 'Proglab 3', 'Sir Adrian'),
    ClassData('Networking', '2-4', 'Room 110', 'Sir Lopez'),
  ],
  'Thu': [
    ClassData('Web Systems', '1-4', 'Proglab 2', 'Ma\'am Reyes'),
    ClassData('Capstone Seminar', '4-6', 'Room 301', 'Dr. Villanueva'),
  ],
  'Fri': [
    ClassData('Database Management', '8-11', 'Proglab 1', 'Sir Cruz'),
    ClassData('Networking Lab', '1-4', 'Netlab', 'Sir Lopez'),
  ],
};

const studentDetails = {
  'ID': '2023-01482',
  'Year and section': '3rd Year, BSIT 3A',
  'Email': 'juan.delacruz@school.edu.ph',
  'Adviser': 'Sir Adrian',
  'Units this term': '21',
  'Status': 'Regular',
};

// ------------------------------------------------------------ SHARED WIDGETS

/// A flat rounded surface used for every card in the app.
class Panel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double radius;

  const Panel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? (dark ? const Color(0xFF1B1F26) : Colors.white),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}

class PageTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const PageTitle(this.title, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: text.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                subtitle!,
                style: text.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String label;
  const SectionHeader(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

// ------------------------------------------------------------ ROOT + NAV BAR

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps each page's state when you switch tabs
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: index,
          children: const [HomePage(), SchedulePage(), ProfilePage()],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: 'Schedule'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------- HOME

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int done = 0;

  @override
  Widget build(BuildContext context) {
    final next = week['Mon']!.first;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final left = tasks.length - done;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        PageTitle(
          'Hi, Juan',
          subtitle: left == 0 ? 'You\'re all caught up.' : '$left tasks left this week',
        ),

        // The one bold element: the next class, set large.
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Panel(
            color: scheme.primary,
            radius: 28,
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _highlighter,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Next class',
                    style: TextStyle(
                      color: _ink,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  next.subject,
                  style: text.headlineLarge?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${next.time.replaceAll('-', '–')} o\'clock',
                  style: text.titleMedium?.copyWith(
                    color: scheme.onPrimary.withAlpha(200),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Icon(Icons.room_outlined,
                        size: 18, color: scheme.onPrimary.withAlpha(200)),
                    const SizedBox(width: 6),
                    Text(next.room,
                        style: TextStyle(color: scheme.onPrimary)),
                    const SizedBox(width: 18),
                    Icon(Icons.person_outline,
                        size: 18, color: scheme.onPrimary.withAlpha(200)),
                    const SizedBox(width: 6),
                    Text(next.prof,
                        style: TextStyle(color: scheme.onPrimary)),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Progress
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Panel(
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 56,
                        height: 56,
                        child: CircularProgressIndicator(
                          value: done / tasks.length,
                          strokeWidth: 6,
                          backgroundColor: scheme.primary.withAlpha(30),
                          color: _highlighter,
                        ),
                      ),
                      Text(
                        '$done/${tasks.length}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$done of ${tasks.length} done',
                          style: text.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      Text(
                        done == tasks.length
                            ? 'Nothing left to submit.'
                            : 'Tick a task when you submit it.',
                        style: text.bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SectionHeader('Tasks'),
        for (final t in tasks)
          TaskWidget(
            taskTitle: t.title,
            taskIcon: Icon(t.icon),
            deadline: t.deadline,
            onToggled: (checked) => setState(() => done += checked ? 1 : -1),
          ),
      ],
    );
  }
}

class TaskWidget extends StatefulWidget {
  final String taskTitle;
  final Widget taskIcon;
  final String? deadline;
  final ValueChanged<bool>? onToggled;

  const TaskWidget({
    super.key,
    required this.taskTitle,
    required this.taskIcon,
    this.deadline,
    this.onToggled,
  });

  @override
  State<TaskWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskWidget> {
  bool isChecked = false;
  bool isVisible = true;

  Future<void> completeTask() async {
    setState(() => isChecked = !isChecked);
    widget.onToggled?.call(isChecked);

    if (isChecked) {
      await Future.delayed(const Duration(seconds: 2));
      // only hide if the user didn't uncheck during the 2 seconds
      if (mounted && isChecked) {
        setState(() => isVisible = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final deadline = widget.deadline ?? 'Today';

    Color chipColor;
    if (deadline == 'Today') {
      chipColor = scheme.error.withAlpha(35);
    } else if (deadline == 'Tomorrow') {
      chipColor = _highlighter.withAlpha(70);
    } else {
      chipColor = scheme.onSurface.withAlpha(18);
    }

    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      alignment: Alignment.topCenter,
      child: isVisible
          ? Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Panel(
                padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
                child: Row(
                  children: [
                    Checkbox(
                      value: isChecked,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                      onChanged: (_) => completeTask(),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: isChecked
                                  ? scheme.onSurface.withAlpha(120)
                                  : scheme.onSurface,
                              decoration: isChecked
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                            child: Text(widget.taskTitle),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: chipColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'Due $deadline',
                              style: const TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconTheme(
                      data: IconThemeData(color: scheme.onSurfaceVariant),
                      child: widget.taskIcon,
                    ),
                  ],
                ),
              ),
            )
          : const SizedBox(width: double.infinity),
    );
  }
}

// ------------------------------------------------------------------ SCHEDULE

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  String day = 'Mon';

  @override
  Widget build(BuildContext context) {
    final classes = week[day]!;
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(
          'Schedule',
          subtitle: '${classes.length} classes on $day',
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(
            children: [
              for (final d in week.keys)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: GestureDetector(
                      onTap: () => setState(() => day = d),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: d == day
                              ? scheme.primary
                              : (dark
                                  ? const Color(0xFF1B1F26)
                                  : Colors.white),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          d,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: d == day
                                ? scheme.onPrimary
                                : scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: classes.isEmpty
              ? const Center(child: Text('No classes on this day.'))
              : ListView(
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    for (final c in classes)
                      ScheduleTile(
                        // new key per day so each tile resets its loading state
                        key: ValueKey('$day-${c.subject}-${c.time}'),
                        subjectIcon: Icon(subjectIcon(c.subject)),
                        subject: c.subject,
                        time: c.time,
                        room: c.room,
                        profName: c.prof,
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

class ScheduleTile extends StatefulWidget {
  final Widget subjectIcon;
  final String subject, time, room, profName;

  const ScheduleTile({
    super.key,
    required this.subjectIcon,
    required this.subject,
    required this.time,
    required this.room,
    required this.profName,
  });

  @override
  State<ScheduleTile> createState() => _ScheduleTileState();
}

class _ScheduleTileState extends State<ScheduleTile> {
  bool loading = true;

  Future<void> loadDetails() async {
    setState(() => loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final color = subjectColor(widget.subject);
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(20));

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Panel(
        padding: EdgeInsets.zero,
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            shape: shape,
            collapsedShape: shape,
            tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            leading: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withAlpha(36),
                borderRadius: BorderRadius.circular(14),
              ),
              child: IconTheme(
                data: IconThemeData(color: color),
                child: widget.subjectIcon,
              ),
            ),
            title: Text(
              widget.subject,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text('${widget.time.replaceAll('-', '–')} o\'clock'),
            onExpansionChanged: (expanded) {
              if (expanded) {
                loadDetails();
              } else {
                setState(() => loading = true); // spinner shows again next time
              }
            },
            children: [
              if (loading)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                )
              else ...[
                ListTile(
                  leading: const Icon(Icons.room_outlined),
                  title: Text(widget.room),
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(widget.profName),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------- PROFILE

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: const [
        PageTitle('Profile'),
        StudentInfoSection(),
      ],
    );
  }
}

class StudentInfoSection extends StatefulWidget {
  const StudentInfoSection({super.key});

  @override
  State<StudentInfoSection> createState() => _StudentInfoSectionState();
}

class _StudentInfoSectionState extends State<StudentInfoSection> {
  bool isLoading = false;
  bool isLoaded = false;

  Future<void> loadStudentInfo() async {
    setState(() {
      isLoading = true;
      isLoaded = false;
    });
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        isLoading = false;
        isLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // ID-card style header
          Panel(
            color: scheme.primary,
            radius: 28,
            padding: const EdgeInsets.all(22),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _highlighter,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'JD',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Juan Dela Cruz',
                        style: text.titleLarge?.copyWith(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'BSIT, 3rd Year',
                        style: text.bodyMedium?.copyWith(
                          color: scheme.onPrimary.withAlpha(200),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: isLoading ? null : loadStudentInfo,
              icon: const Icon(Icons.badge_outlined),
              label: Text(isLoaded ? 'Reload student information' : 'Load student information'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (isLoading) const Padding(
            padding: EdgeInsets.all(16),
            child: CircularProgressIndicator(),
          ),
          if (isLoaded)
            Panel(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  for (final e in studentDetails.entries.indexed) ...[
                    if (e.$1 != 0)
                      Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: scheme.outlineVariant.withAlpha(120),
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(e.$2.key,
                              style: TextStyle(
                                  color: scheme.onSurfaceVariant)),
                          Flexible(
                            child: Text(
                              e.$2.value,
                              textAlign: TextAlign.end,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
