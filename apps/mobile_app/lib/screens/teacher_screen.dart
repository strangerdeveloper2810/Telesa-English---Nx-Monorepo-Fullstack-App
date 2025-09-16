import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:convert';
import '../services/api_service.dart';
import '../services/auth_service.dart';

class TeacherScreen extends StatefulWidget {
  const TeacherScreen({super.key});

  @override
  State<TeacherScreen> createState() => _TeacherScreenState();
}

class _TeacherScreenState extends State<TeacherScreen> {
  List<dynamic> teachers = [];
  List<dynamic> filteredTeachers = [];
  bool isLoading = true;
  String? error;
  String selectedSkill = 'All Skills';
  String selectedPriceRange = '200.000 - 400.000/h';
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));

  @override
  void initState() {
    super.initState();
    _loadTeachers();
  }

  Future<void> _loadTeachers() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final apiService = Provider.of<ApiService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      final teachersData = await apiService.getTeachers(authService);
      
      // Transform API data to match PDF design
      final transformedTeachers = teachersData.map((teacher) {
        final user = teacher['user'] ?? {};
        final specialization = teacher['specialization'] ?? 'General English';
        
        // Parse skills from specialization
        List<String> skills = [];
        if (specialization.startsWith('[')) {
          try {
            final parsed = jsonDecode(specialization);
            if (parsed is List) {
              skills = parsed.cast<String>();
            }
          } catch (e) {
            skills = [specialization];
          }
        } else {
          skills = [specialization];
        }
        
        // Map to Vietnamese names and skills for demo
        final vietnameseNames = [
          'Kim Anh Tran', 'Nguyen Hai Dang', 'Dang Quynh Trang', 
          'Hoang Ngoc Mai', 'Van Mai Phuong', 'Tran Cong Minh'
        ];
        final skillIcons = ['Reading', 'Speaking', 'Writing'];
        final randomSkills = List.generate(2 + ((teacher['id'] as int) % 2), (index) => skillIcons[index % skillIcons.length]);
        
        return {
          ...teacher,
          'user': {
            ...user,
            'name': vietnameseNames[(teacher['id'] as int) % vietnameseNames.length],
          },
          'skills': randomSkills,
          'experience_years': 1 + ((teacher['id'] as int) % 6), // 1-6 years
          'rating': (4.5 + ((teacher['id'] as int) % 5) * 0.1).toStringAsFixed(1), // 4.5-4.9
          'total_reviews': 12 + ((teacher['id'] as int) % 20), // 12-31 reviews
        };
      }).toList();
      
      setState(() {
        teachers = transformedTeachers;
        filteredTeachers = transformedTeachers;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = 'Error: ${e.toString()}';
        isLoading = false;
      });
      _showToast('Failed to load teachers: ${e.toString()}', isError: true);
    }
  }

  void _applyFilters() {
    setState(() {
      filteredTeachers = teachers.where((teacher) {
        // Filter by skill
        if (selectedSkill != 'All Skills') {
          final skills = teacher['skills'] as List<String>? ?? [];
          if (!skills.any((skill) => skill.toLowerCase().contains(selectedSkill.toLowerCase()))) {
            return false;
          }
        }
        
        // Filter by price range
        final hourlyRateStr = teacher['hourly_rate']?.toString() ?? '0';
        final hourlyRate = double.tryParse(hourlyRateStr) ?? 0.0;
        if (selectedPriceRange == '200.000 - 400.000/h') {
          if (hourlyRate < 200000 || hourlyRate > 400000) {
            return false;
          }
        } else if (selectedPriceRange == '400.000 - 600.000/h') {
          if (hourlyRate < 400000 || hourlyRate > 600000) {
            return false;
          }
        }
        
        return true;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Teacher',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              // TODO: Implement search functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {
              // TODO: Implement notifications
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey[200]!, width: 1),
              ),
            ),
            child: Row(
              children: [
                // Skills Filter
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.filter_list, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedSkill,
                              isExpanded: true,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                              items: const [
                                DropdownMenuItem(value: 'All Skills', child: Text('All Skills')),
                                DropdownMenuItem(value: 'Reading', child: Text('Reading')),
                                DropdownMenuItem(value: 'Speaking', child: Text('Speaking')),
                                DropdownMenuItem(value: 'Writing', child: Text('Writing')),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedSkill = value!;
                                });
                                _applyFilters();
                              },
                            ),
                          ),
                        ),
                        Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey[600]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                
                // Price Range Filter
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedPriceRange,
                              isExpanded: true,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                              items: const [
                                DropdownMenuItem(value: '200.000 - 400.000/h', child: Text('200.000 - 400.000/h')),
                                DropdownMenuItem(value: '400.000 - 600.000/h', child: Text('400.000 - 600.000/h')),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedPriceRange = value!;
                                });
                                _applyFilters();
                              },
                            ),
                          ),
                        ),
                        Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey[600]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                
                // Date Filter
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 8),
                      Text(
                        '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Teachers List
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              error!,
                              style: TextStyle(color: Colors.grey[600]),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: _loadTeachers,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : filteredTeachers.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.person_search, size: 64, color: Colors.grey[400]),
                                const SizedBox(height: 16),
                                Text(
                                  'No teachers found',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Try adjusting your filters',
                                  style: TextStyle(color: Colors.grey[500]),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: filteredTeachers.length,
                            itemBuilder: (context, index) {
                              final teacher = Map<String, dynamic>.from(filteredTeachers[index]);
                              return _TeacherCard(
                                teacher: teacher,
                                onTap: () => _showTeacherDetail(teacher),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }

  void _showToast(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showTeacherDetail(Map<String, dynamic> teacher) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TeacherDetailScreen(teacher: teacher),
      ),
    );
  }
}

class _TeacherCard extends StatelessWidget {
  final Map<String, dynamic> teacher;
  final VoidCallback onTap;

  const _TeacherCard({
    required this.teacher,
    required this.onTap,
  });

  String _getTeacherImage(dynamic teacherId) {
    final images = [
      'https://i.pravatar.cc/200?img=1',
      'https://i.pravatar.cc/200?img=2',
      'https://i.pravatar.cc/200?img=3',
      'https://i.pravatar.cc/200?img=4',
      'https://i.pravatar.cc/200?img=5',
      'https://i.pravatar.cc/200?img=6',
      'https://i.pravatar.cc/200?img=7',
      'https://i.pravatar.cc/200?img=8',
    ];
    return images[(teacherId as int) % images.length];
  }

  @override
  Widget build(BuildContext context) {
    final user = teacher['user'] ?? {};
    final name = user['name'] ?? 'Unknown Teacher';
    final experience = teacher['experience_years'] ?? 3;
    final skills = teacher['skills'] as List<String>? ?? ['General'];
    final hourlyRateStr = teacher['hourly_rate']?.toString() ?? '300000';
    final hourlyRate = int.tryParse(hourlyRateStr) ?? 300000;
    final ratingStr = teacher['rating']?.toString() ?? '0.0';
    final rating = double.tryParse(ratingStr) ?? 0.0;
    final totalReviews = teacher['total_reviews'] ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Profile Picture
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: Image.network(
                      _getTeacherImage(teacher['id']),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.pink[100],
                          child: Icon(
                            Icons.person,
                            size: 30,
                            color: Colors.pink[600],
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
                const SizedBox(width: 16),
                
                // Teacher Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$experience year${experience > 1 ? 's' : ''}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      
                      // Skills
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: skills.take(3).map((skill) {
                          IconData icon;
                          Color color;
                          switch (skill.toLowerCase()) {
                            case 'reading':
                              icon = Icons.menu_book;
                              color = Colors.blue;
                              break;
                            case 'speaking':
                              icon = Icons.record_voice_over;
                              color = Colors.green;
                              break;
                            case 'writing':
                              icon = Icons.edit;
                              color = Colors.orange;
                              break;
                            default:
                              icon = Icons.school;
                              color = Colors.purple;
                          }
                          
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(icon, size: 12, color: color),
                                const SizedBox(width: 4),
                                Text(
                                  skill,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: color,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                
                // Price and Rating
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${(hourlyRate / 1000).round()}K vnd',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          size: 16,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$rating ($totalReviews)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: onTap,
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFF9C0059),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Book now',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TeacherDetailScreen extends StatefulWidget {
  final Map<String, dynamic> teacher;

  const TeacherDetailScreen({super.key, required this.teacher});

  @override
  State<TeacherDetailScreen> createState() => _TeacherDetailScreenState();
}

class _TeacherDetailScreenState extends State<TeacherDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedDate = '';
  String selectedTime = '';
  int selectedDuration = 30;

  String _getTeacherBackgroundImage(dynamic teacherId) {
    final images = [
      'https://picsum.photos/400/300?random=10',
      'https://picsum.photos/400/300?random=11',
      'https://picsum.photos/400/300?random=12',
      'https://picsum.photos/400/300?random=13',
      'https://picsum.photos/400/300?random=14',
      'https://picsum.photos/400/300?random=15',
      'https://picsum.photos/400/300?random=16',
      'https://picsum.photos/400/300?random=17',
    ];
    return images[(teacherId as int) % images.length];
  }

  String _getTeacherImage(dynamic teacherId) {
    final images = [
      'https://i.pravatar.cc/200?img=1',
      'https://i.pravatar.cc/200?img=2',
      'https://i.pravatar.cc/200?img=3',
      'https://i.pravatar.cc/200?img=4',
      'https://i.pravatar.cc/200?img=5',
      'https://i.pravatar.cc/200?img=6',
      'https://i.pravatar.cc/200?img=7',
      'https://i.pravatar.cc/200?img=8',
    ];
    return images[(teacherId as int) % images.length];
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.teacher['user'] ?? {};
    final name = user['name'] ?? 'Unknown Teacher';
    final experience = widget.teacher['experience_years'] ?? 3;
    final ratingStr = widget.teacher['rating']?.toString() ?? '0.0';
    final rating = double.tryParse(ratingStr) ?? 0.0;
    final totalReviews = widget.teacher['total_reviews'] ?? 0;
    final bio = widget.teacher['bio'] ?? 'No bio available';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Profile Header with Background
          Container(
            height: 280,
            child: Stack(
              children: [
                // Background Image
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(_getTeacherBackgroundImage(widget.teacher['id'])),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Gradient Overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.3),
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ),
                // Profile Content
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      // Profile Picture
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            _getTeacherImage(widget.teacher['id']),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.pink[100],
                                child: Icon(
                                  Icons.person,
                                  size: 60,
                                  color: Colors.pink[600],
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
                      const SizedBox(height: 16),
                      
                      // Name with verification
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Stats Cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.access_time,
                    value: '$experience Years',
                    label: 'Experience',
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.star,
                    value: rating.toString(),
                    label: 'Ratings',
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.school,
                    value: '$totalReviews+',
                    label: 'Students',
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
          
          // Tabs
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey[200]!, width: 1),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF9C0059),
              unselectedLabelColor: Colors.grey[600],
              indicatorColor: const Color(0xFF9C0059),
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: 'About'),
                Tab(text: 'Schedule'),
                Tab(text: 'Education'),
                Tab(text: 'Reviews'),
              ],
            ),
          ),
          
          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAboutTab(bio),
                _buildScheduleTab(),
                _buildEducationTab(),
                _buildReviewsTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () => _showBookingModal(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9C0059),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Booking',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab(String bio) {
    final experience = widget.teacher['experience_years'] ?? 3;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection(
            'About me',
            'I have $experience year${experience > 1 ? 's' : ''} of experience teaching English. My goal is to help students build confidence and improve their English skills through interactive and engaging lessons.',
          ),
          const SizedBox(height: 24),
          _buildSection(
            'Teaching Style',
            'In my classes, I always create a friendly and comfortable learning environment. I encourage students to actively participate in reading, speaking, and writing activities to improve naturally and effectively.',
          ),
          const SizedBox(height: 24),
          _buildSection(
            'Materials',
            'I use modern textbooks combined with practical resources such as articles, short conversations, videos, and flashcards to make lessons both useful and engaging.',
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleTab() {
    return const Center(
      child: Text('Schedule information will be displayed here'),
    );
  }

  Widget _buildEducationTab() {
    return const Center(
      child: Text('Education information will be displayed here'),
    );
  }

  Widget _buildReviewsTab() {
    return const Center(
      child: Text('Reviews will be displayed here'),
    );
  }

  void _showBookingModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookingModal(teacher: widget.teacher),
    );
  }
}

class BookingModal extends StatefulWidget {
  final Map<String, dynamic> teacher;

  const BookingModal({super.key, required this.teacher});

  @override
  State<BookingModal> createState() => _BookingModalState();
}

class _BookingModalState extends State<BookingModal> {
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  String selectedTime = '';
  String selectedTimeSlot = '';
  int selectedDuration = 30;
  List<Map<String, dynamic>> availableSlots = [];
  bool isLoadingSlots = false;

  @override
  void initState() {
    super.initState();
    _loadAvailableSlots();
  }

  Future<void> _loadAvailableSlots() async {
    setState(() {
      isLoadingSlots = true;
    });

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final apiService = Provider.of<ApiService>(context, listen: false);
      
      final dateStr = '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';
      final response = await apiService.getAvailableSlots(authService, widget.teacher['user_id'].toString(), dateStr);
      
      setState(() {
        availableSlots = List<Map<String, dynamic>>.from(response['slots'] ?? []);
        isLoadingSlots = false;
        
        // Auto-select first available slot
        final availableSlotList = availableSlots.where((slot) => slot['available'] == true).toList();
        if (availableSlotList.isNotEmpty) {
          selectedTime = availableSlotList.first['formatted_time'] as String;
          selectedTimeSlot = availableSlotList.first['time'] as String;
        }
      });
      
      // Debug: Print available slots
      print('Available slots: ${availableSlots.where((slot) => slot['available'] == true).map((slot) => '${slot['time']} (${slot['formatted_time']})').toList()}');
      print('Auto-selected: $selectedTimeSlot ($selectedTime)');
    } catch (e) {
      setState(() {
        isLoadingSlots = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading slots: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.all(16),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hourlyRateStr = widget.teacher['hourly_rate']?.toString() ?? '300000';
    final hourlyRate = double.tryParse(hourlyRateStr) ?? 300000.0;
    final totalPrice = hourlyRate * selectedDuration / 60;

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Text(
                  'Book a Lesson',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Selection
                  const Text(
                    'Select Date',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 7,
                      itemBuilder: (context, index) {
                        final date = DateTime.now().add(Duration(days: index + 1));
                        final isSelected = selectedDate.day == date.day;
                        
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDate = date;
                              selectedTime = '';
                              selectedTimeSlot = '';
                            });
                            _loadAvailableSlots();
                          },
                          child: Container(
                            width: 70,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF9C0059) : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _getWeekday(date.weekday),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isSelected ? Colors.white : Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  date.day.toString(),
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? Colors.white : Colors.black,
                                  ),
                                ),
                                Text(
                                  _getMonth(date.month),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isSelected ? Colors.white : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Time Selection
                  const Text(
                    'Select Time',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  if (isLoadingSlots)
                    const Center(child: CircularProgressIndicator())
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: availableSlots.where((slot) => slot['available'] == true).map((slot) {
                        final formattedTime = slot['formatted_time'] as String;
                        final timeSlot = slot['time'] as String;
                        final isSelected = selectedTime == formattedTime;
                        
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedTime = formattedTime;
                              selectedTimeSlot = timeSlot; // Store the actual time slot
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF9C0059) : Colors.grey[100],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              formattedTime,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  
                  const SizedBox(height: 24),
                  
                  // Duration Selection
                  const Text(
                    'Duration',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [30, 45, 60].map((duration) {
                      final isSelected = selectedDuration == duration;
                      
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDuration = duration;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF9C0059) : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$duration min',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Price Summary
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Price',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${_formatPrice(totalPrice.round())} VND',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF9C0059),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Confirm Button
          Container(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: selectedTime.isNotEmpty && selectedTimeSlot.isNotEmpty ? _confirmBooking : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9C0059),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Confirm Booking',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getWeekday(int weekday) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return weekdays[weekday - 1];
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  Future<void> _confirmBooking() async {
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final apiService = Provider.of<ApiService>(context, listen: false);
      
      final scheduledAt = '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')} ${selectedTimeSlot}';
      final hourlyRateStr = widget.teacher['hourly_rate']?.toString() ?? '300000';
      final hourlyRate = double.tryParse(hourlyRateStr) ?? 300000.0;
      final price = hourlyRate * selectedDuration / 60;
      
      final bookingData = {
        'teacher_id': widget.teacher['user_id'],
        'scheduled_at': scheduledAt,
        'duration_minutes': selectedDuration,
        'payment_method': 'credit_card',
        'notes': 'Booking from mobile app',
      };
      
      print('Booking data: $bookingData');
      print('Selected time slot: $selectedTimeSlot');
      print('Selected time: $selectedTime');
      
      final response = await apiService.createBooking(authService, bookingData);
      
      if (mounted) {
        Navigator.pop(context); // Close modal
        Navigator.pop(context); // Close teacher detail
        
        // Show success toast
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Booking created successfully!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.fromLTRB(16, 50, 16, 16), // Top margin để hiển thị ở trên
            duration: const Duration(seconds: 3),
          ),
        );
        
        // Navigate to payment screen
        Navigator.pushNamed(
          context,
          '/payment',
          arguments: {
            'bookingData': {
              'teacher': widget.teacher,
              'date': selectedDate,
              'time': selectedTime,
              'duration': selectedDuration,
              'price': price,
              'booking': response['booking'],
            }
          },
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Booking failed: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.all(16),
          ),
        );
      }
    }
  }
}