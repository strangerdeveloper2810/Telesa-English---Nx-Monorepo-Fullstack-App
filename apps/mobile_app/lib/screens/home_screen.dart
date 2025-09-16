import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/api_service.dart';
import 'lesson_screen.dart';
import 'teacher_screen.dart';
import 'progress_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  List<dynamic> _courses = [];
  List<dynamic> _notifications = [];
  bool _isLoading = true;
  final List<String> _week = const ['Tu','We','Th','Fr','Sa','Su','Mo'];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final apiService = Provider.of<ApiService>(context, listen: false);

    try {
      final courses = await apiService.getCourses(authService);
      final notifications = await apiService.getNotifications(authService);

      setState(() {
        _courses = courses;
        _notifications = notifications;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading data: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final isStudent = authService.isStudent;
    
    // Different navigation items based on user role
    final navigationItems = isStudent ? _getStudentNavigationItems() : _getTeacherNavigationItems();
    final tabChildren = isStudent ? _getStudentTabChildren() : _getTeacherTabChildren();
    
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: tabChildren,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: navigationItems,
      ),
    );
  }

  Widget _buildHomeTab() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Telesa English'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  // Show notifications
                },
              ),
              if (_notifications.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${_notifications.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _WelcomeBanner(),
                    const SizedBox(height: 20),

                    const _SectionTitle(title: 'Continue Learning'),
                    const SizedBox(height: 12),
                    const _ContinueLearningCard(),

                    const SizedBox(height: 20),
                    _KeepMovingForward(),

                    const SizedBox(height: 20),
                    const _SectionWithAction(title: 'English for Kids'),
                    const SizedBox(height: 12),
                    _HorizontalCourses(courses: _courses),

                    const SizedBox(height: 20),
                    const _SectionWithAction(title: 'English Lessons for Adults'),
                    const SizedBox(height: 12),
                    _HorizontalCourses(courses: _courses),

                    const SizedBox(height: 20),
                    const _SectionWithAction(title: 'Favorite Mentor'),
                    const SizedBox(height: 12),
                    const _MentorGrid(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildLessonTab() {
    return const LessonScreen();
  }

  Widget _buildTeacherTab() {
    return const TeacherScreen();
  }

  Widget _buildMessageTab() {
    return const Scaffold(
      body: Center(
        child: Text('Message Tab - Coming Soon'),
      ),
    );
  }

  Widget _buildAccountTab() {
    return const ProfileScreen();
  }

  // Navigation items for students
  List<BottomNavigationBarItem> _getStudentNavigationItems() {
    return const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.menu_book),
        label: 'Lesson',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.school),
        label: 'Teacher',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.message),
        label: 'Message',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: 'Account',
      ),
    ];
  }

  // Navigation items for teachers
  List<BottomNavigationBarItem> _getTeacherNavigationItems() {
    return const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.menu_book),
        label: 'Lesson',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.message),
        label: 'Message',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: 'Account',
      ),
    ];
  }

  // Tab children for students
  List<Widget> _getStudentTabChildren() {
    return [
      _buildHomeTab(),
      _buildLessonTab(),
      _buildTeacherTab(),
      _buildMessageTab(),
      _buildAccountTab(),
    ];
  }

  // Tab children for teachers
  List<Widget> _getTeacherTabChildren() {
    return [
      _buildHomeTab(),
      _buildLessonTab(),
      _buildMessageTab(),
      _buildAccountTab(),
    ];
  }
}

class _WelcomeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE91E63), Color(0xFF9C27B0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Get discounts up to\n45%, for purchases\ntoday',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 12),
                _PillButton(label: 'Explore Class'),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white24,
            child: Icon(Icons.school, color: Colors.white, size: 36),
          ),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String label;
  const _PillButton({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(label, style: const TextStyle(color: Color(0xFF9C0059), fontWeight: FontWeight.w600)),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700));
  }
}

class _SectionWithAction extends StatelessWidget {
  final String title;
  const _SectionWithAction({required this.title});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF9C0059),
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
          child: const Text('View All'),
        ),
      ],
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF4F8BFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.menu_book, color: Color(0xFF4F8BFF))),
              SizedBox(width: 12),
              Expanded(
                child: Text('Practical English for Work & Life', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Learn basic vocabulary and common phrases', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 12),
          Row(
            children: const [
              _InfoChip(text: 'Lesson 3 of 10'),
              SizedBox(width: 8),
              _InfoChip(text: '30% Completed'),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.3,
              color: Colors.white,
              backgroundColor: Colors.white24,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF4F8BFF),
                backgroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              onPressed: () {},
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String text;
  const _InfoChip({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
      child: Text(text, style: const TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}

class _KeepMovingForward extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF9C0059).withOpacity(0.4), width: 2),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Keep Moving Forward', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...['Tu','We','Th','Fr','Sa','Su','Mo'].map((d) => Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _DayBadge(label: d, active: d != 'Su' && d != 'Mo'),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('In Progress', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          const _LessonCard(
            color: Color(0xFF6E7BFF),
            title: 'Word Puzzles & Vocabulary',
            minutes: '10 minutes',
            questions: '10 questions',
          ),
          const SizedBox(height: 12),
          const _LessonCard(
            color: Color(0xFF9C0059),
            title: 'Listening & Pronunciation',
            minutes: '10 minutes',
            questions: '10 questions',
          ),
        ],
      ),
    );
  }
}

class _DayBadge extends StatelessWidget {
  final String label;
  final bool active;
  const _DayBadge({required this.label, required this.active});
  @override
  Widget build(BuildContext context) {
    final isFire = label == 'Sa';
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFE8FFF0) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: active ? Colors.green : Colors.grey.shade300),
          ),
          child: Center(
            child: isFire ? const Icon(Icons.local_fire_department, color: Colors.orange) : const Icon(Icons.check_circle, color: Colors.green),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _LessonCard extends StatelessWidget {
  final Color color;
  final String title;
  final String minutes;
  final String questions;
  const _LessonCard({required this.color, required this.title, required this.minutes, required this.questions});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.withOpacity(0.9), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.extension, color: Colors.deepPurple)),
              const SizedBox(width: 12),
              const Text('Quiz', style: TextStyle(color: Colors.white70)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                child: const Text('3/10\nYour Score', textAlign: TextAlign.center),
              )
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            _WhiteChip(text: minutes),
            _WhiteChip(text: questions),
          ]),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: 0.3, color: Colors.white, backgroundColor: Colors.white24, minHeight: 6),
          ),
        ],
      ),
    );
  }
}

class _WhiteChip extends StatelessWidget {
  final String text;
  const _WhiteChip({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Text(text),
    );
  }
}

class _HorizontalCourses extends StatelessWidget {
  final List<dynamic> courses;
  const _HorizontalCourses({required this.courses});
  
  String _getCourseImage(int index) {
    final images = [
      'https://picsum.photos/400/200?random=1',
      'https://picsum.photos/400/200?random=2',
      'https://picsum.photos/400/200?random=3',
      'https://picsum.photos/400/200?random=4',
      'https://picsum.photos/400/200?random=5',
      'https://picsum.photos/400/200?random=6',
    ];
    return images[index % images.length];
  }
  
  @override
  Widget build(BuildContext context) {
    final list = courses.isNotEmpty ? courses : List.generate(6, (i) => {
      'title': i % 2 == 0 ? 'Fun English Journey' : 'English for Everyday Communication',
      'description': 'Learn basic vocabulary and common phrases',
      'rating': 4.9,
    });
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final c = list[index];
          return Container(
            width: 240,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0,2))]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      _getCourseImage(index),
                      width: double.infinity,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Center(
                            child: Icon(Icons.image, color: Colors.grey),
                          ),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey[200],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c['title'] ?? 'Course', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(c['description'] ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 6),
                      Row(children: const [Icon(Icons.star, size: 16, color: Colors.amber), SizedBox(width: 4), Text('4.9 (12)'), Spacer(), Text('See more', style: TextStyle(color: Color(0xFF9C0059), fontWeight: FontWeight.w600))]),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MentorGrid extends StatelessWidget {
  const _MentorGrid();
  
  String _getMentorImage(int index) {
    final images = [
      'https://i.pravatar.cc/200?img=1',
      'https://i.pravatar.cc/200?img=2',
      'https://i.pravatar.cc/200?img=3',
      'https://i.pravatar.cc/200?img=4',
      'https://i.pravatar.cc/200?img=5',
      'https://i.pravatar.cc/200?img=6',
    ];
    return images[index % images.length];
  }
  
  @override
  Widget build(BuildContext context) {
    final mentors = List.generate(6, (i) => {
      'name': 'Minseo Kim',
      'experience': '5 years',
      'skills': 'Reading  Speaking  Writing',
      'rating': '4.9 (12)'
    });
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: mentors.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 0.82),
      itemBuilder: (context, index) {
        final m = mentors[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFEDE7F6)),
            boxShadow: [BoxShadow(color: Colors.black12.withOpacity(0.05), blurRadius: 10, offset: const Offset(0,4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                      child: Image.network(
                        _getMentorImage(index),
                        width: double.infinity,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[200],
                            child: const Center(
                              child: Icon(Icons.person, size: 50, color: Colors.grey),
                            ),
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: Colors.grey[200],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.bookmark_border, size: 18, color: Colors.black54),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Minseo Kim', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    const SizedBox(height: 2),
                    RichText(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      text: const TextSpan(
                        style: TextStyle(color: Colors.black87),
                        children: [
                          TextSpan(text: 'Experience: '),
                          TextSpan(text: '5 years', style: TextStyle(fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: const [
                        Icon(Icons.menu_book, size: 14, color: Colors.purple),
                        SizedBox(width: 6),
                        Expanded(child: Text('Reading  Speaking  Writing', maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const _MentorFooterRow(),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class _MentorFooterRow extends StatelessWidget {
  const _MentorFooterRow();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Icon(Icons.star, size: 16, color: Colors.amber),
        SizedBox(width: 4),
        Text('4.9 (12)'),
        Spacer(),
        Text('Book now', style: TextStyle(color: Color(0xFF9C0059), fontWeight: FontWeight.w700)),
      ],
    );
  }
}
