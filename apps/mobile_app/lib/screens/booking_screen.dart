import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/auth_service.dart';
import '../services/api_service.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  List<dynamic> _teachers = [];
  List<dynamic> _bookings = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final apiService = Provider.of<ApiService>(context, listen: false);

    try {
      final teachers = await apiService.getTeachers(authService);
      final bookings = await apiService.getBookings(authService);

      setState(() {
        _teachers = teachers;
        _bookings = bookings;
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showBookingDialog(),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: _bookings.isEmpty
                  ? const Center(
                      child: Text('No bookings yet'),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _bookings.length,
                      itemBuilder: (context, index) {
                        final booking = _bookings[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _getStatusColor(booking['status']),
                              child: Icon(
                                _getStatusIcon(booking['status']),
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              booking['teacher']?['user']?['name'] ?? 'Unknown Teacher',
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormat('MMM dd, yyyy - HH:mm').format(
                                    DateTime.parse(booking['scheduled_at']),
                                  ),
                                ),
                                Text('${booking['duration_minutes']} minutes'),
                              ],
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '₫${booking['price']?.toString() ?? '0'}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _getStatusColor(booking['status']),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    booking['status']?.toString().toUpperCase() ?? 'UNKNOWN',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            onTap: () => _showBookingDetails(booking),
                          ),
                        );
                      },
                    ),
            ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'confirmed':
        return Colors.blue;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String? status) {
    switch (status) {
      case 'completed':
        return Icons.check;
      case 'confirmed':
        return Icons.event_available;
      case 'pending':
        return Icons.schedule;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }

  void _showBookingDialog() {
    if (_teachers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No teachers available'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => BookingDialog(
        teachers: _teachers,
        onBookingCreated: () {
          _loadData();
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showBookingDetails(Map<String, dynamic> booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Booking Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Teacher: ${booking['teacher']?['user']?['name'] ?? 'Unknown'}'),
            Text('Date: ${DateFormat('MMM dd, yyyy').format(DateTime.parse(booking['scheduled_at']))}'),
            Text('Time: ${DateFormat('HH:mm').format(DateTime.parse(booking['scheduled_at']))}'),
            Text('Duration: ${booking['duration_minutes']} minutes'),
            Text('Price: ₫${booking['price']?.toString() ?? '0'}'),
            Text('Status: ${booking['status']?.toString().toUpperCase() ?? 'UNKNOWN'}'),
            if (booking['notes'] != null)
              Text('Notes: ${booking['notes']}'),
          ],
        ),
        actions: [
          if (booking['status'] == 'pending' || booking['status'] == 'confirmed')
            TextButton(
              onPressed: () => _cancelBooking(booking['id']),
              child: const Text('Cancel'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelBooking(int bookingId) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final apiService = Provider.of<ApiService>(context, listen: false);

    try {
      await apiService.cancelBooking(authService, bookingId);
      _loadData();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking cancelled successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error cancelling booking: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}

class BookingDialog extends StatefulWidget {
  final List<dynamic> teachers;
  final VoidCallback onBookingCreated;

  const BookingDialog({
    super.key,
    required this.teachers,
    required this.onBookingCreated,
  });

  @override
  State<BookingDialog> createState() => _BookingDialogState();
}

class _BookingDialogState extends State<BookingDialog> {
  int? _selectedTeacherId;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  int _duration = 60;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Book a Lesson'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Teacher Selection
            DropdownButtonFormField<int>(
              value: _selectedTeacherId,
              decoration: const InputDecoration(
                labelText: 'Select Teacher',
                border: OutlineInputBorder(),
              ),
              items: widget.teachers.map((teacher) {
                return DropdownMenuItem<int>(
                  value: teacher['user_id'],
                  child: Text(teacher['user']?['name'] ?? 'Unknown Teacher'),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTeacherId = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // Date Selection
            ListTile(
              title: const Text('Select Date'),
              subtitle: Text(_selectedDate == null
                  ? 'No date selected'
                  : DateFormat('MMM dd, yyyy').format(_selectedDate!)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (date != null) {
                  setState(() {
                    _selectedDate = date;
                  });
                }
              },
            ),

            // Time Selection
            ListTile(
              title: const Text('Select Time'),
              subtitle: Text(_selectedTime == null
                  ? 'No time selected'
                  : _selectedTime!.format(context)),
              trailing: const Icon(Icons.access_time),
              onTap: () async {
                final time = await showTimePicker(
                  context: context,
                  initialTime: const TimeOfDay(hour: 9, minute: 0),
                );
                if (time != null) {
                  setState(() {
                    _selectedTime = time;
                  });
                }
              },
            ),

            // Duration Selection
            DropdownButtonFormField<int>(
              value: _duration,
              decoration: const InputDecoration(
                labelText: 'Duration',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 30, child: Text('30 minutes')),
                DropdownMenuItem(value: 45, child: Text('45 minutes')),
                DropdownMenuItem(value: 60, child: Text('60 minutes')),
                DropdownMenuItem(value: 90, child: Text('90 minutes')),
              ],
              onChanged: (value) {
                setState(() {
                  _duration = value!;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _canSubmit() ? _submitBooking : null,
          child: const Text('Book Lesson'),
        ),
      ],
    );
  }

  bool _canSubmit() {
    return _selectedTeacherId != null &&
        _selectedDate != null &&
        _selectedTime != null;
  }

  Future<void> _submitBooking() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final apiService = Provider.of<ApiService>(context, listen: false);

    final scheduledAt = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    try {
      await apiService.createBooking(authService, {
        'teacher_id': _selectedTeacherId,
        'scheduled_at': scheduledAt.toIso8601String(),
        'duration_minutes': _duration,
      });

      widget.onBookingCreated();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking created successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error creating booking: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
