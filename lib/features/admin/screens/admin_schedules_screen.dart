import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/location_service.dart';

class AdminSchedulesScreen extends StatefulWidget {
  const AdminSchedulesScreen({super.key});

  @override
  State<AdminSchedulesScreen> createState() => _AdminSchedulesScreenState();
}

class _AdminSchedulesScreenState extends State<AdminSchedulesScreen> {
  List<Map<String, dynamic>> _schedules = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadSchedules();
  }

  Future<void> _loadSchedules() async {
    setState(() {
      _isLoading = true;
    });

    // Mock schedules data - replace with actual API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _schedules = [
        {
          'id': '1',
          'village': 'Perungalathur',
          'ward': 'Ward 1',
          'district': 'Chennai',
          'panchayat': 'Tambaram',
          'days': ['MON', 'WED', 'FRI'],
          'time': '07:00',
          'status': 'Active'
        },
        {
          'id': '2',
          'village': 'Tambaram',
          'ward': 'Ward 2',
          'district': 'Chennai',
          'panchayat': 'Tambaram',
          'days': ['TUE', 'THU', 'SAT'],
          'time': '08:00',
          'status': 'Active'
        },
      ];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('GramConnect'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => _showCreateScheduleDialog(),
            icon: const Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
            icon: const Icon(
              Icons.notifications_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadSchedules,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Real Stats Cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard('Total Schedules', _schedules.length.toString(), Icons.schedule, AppTheme.primaryColor),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard('Active', _getActiveSchedulesCount().toString(), Icons.check_circle, AppTheme.successColor),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard('Inactive', _getInactiveSchedulesCount().toString(), Icons.cancel, AppTheme.errorColor),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Schedules List
              const Text(
                'Garbage Collection Schedules',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                  fontFamily: 'Inter',
                ),
              ),

              const SizedBox(height: 12),

              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else if (_schedules.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(
                          Icons.schedule_outlined,
                          size: 48,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No schedules found',
                          style: AppTheme.bodyMedium.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ..._buildSchedulesList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              count,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _getActiveSchedulesCount() {
    return _schedules.where((schedule) => schedule['status'] == 'Active').length;
  }

  int _getInactiveSchedulesCount() {
    return _schedules.where((schedule) => schedule['status'] == 'Inactive').length;
  }

  List<Widget> _buildSchedulesList() {
    return _schedules.map((schedule) {
      return Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: schedule['status'] == 'Active'
                  ? AppTheme.successColor.withOpacity(0.1)
                  : AppTheme.errorColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.delete_outline,
              color: schedule['status'] == 'Active' ? AppTheme.successColor : AppTheme.errorColor,
              size: 20,
            ),
          ),
          title: Text('${schedule['village']}, ${schedule['ward']}', style: AppTheme.titleSmall),
          subtitle: Text('${(schedule['days'] as List).join(', ')} at ${schedule['time']}', style: AppTheme.bodySmall),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: schedule['status'] == 'Active'
                  ? AppTheme.successColor.withOpacity(0.1)
                  : AppTheme.errorColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              schedule['status']!,
              style: TextStyle(
                color: schedule['status'] == 'Active' ? AppTheme.successColor : AppTheme.errorColor,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          onTap: () => _showEditScheduleDialog(schedule),
        ),
      );
    }).toList();
  }

  void _showCreateScheduleDialog() {
    _showScheduleDialog(null);
  }

  void _showEditScheduleDialog(Map<String, dynamic> schedule) {
    _showScheduleDialog(schedule);
  }

  void _showScheduleDialog(Map<String, dynamic>? schedule) {
    final isEdit = schedule != null;

    String? selectedDistrict = schedule?['district'];
    String? selectedPanchayat = schedule?['panchayat'];
    String? selectedVillage = schedule?['village'];
    String? selectedWard = schedule?['ward'];
    final timeController = TextEditingController(text: schedule?['time'] ?? '07:00');
    final selectedDays = List<String>.from(schedule?['days'] ?? <String>[]);

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'Edit Schedule' : 'Create Schedule'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // District Dropdown
                DropdownButtonFormField<String>(
                  value: selectedDistrict,
                  decoration: InputDecoration(
                    labelText: 'District',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
                    ),
                  ),
                  items: LocationService.districts.map((district) {
                    return DropdownMenuItem(
                      value: district,
                      child: Text(district),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setDialogState(() {
                      selectedDistrict = value;
                      selectedPanchayat = null;
                      selectedVillage = null;
                      selectedWard = null;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Panchayat Dropdown
                DropdownButtonFormField<String>(
                  value: selectedPanchayat,
                  decoration: InputDecoration(
                    labelText: 'Panchayat',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
                    ),
                  ),
                  items: selectedDistrict != null
                      ? LocationService.getPanchayats(selectedDistrict!).map((panchayat) {
                    return DropdownMenuItem(
                      value: panchayat,
                      child: Text(panchayat),
                    );
                  }).toList()
                      : [],
                  onChanged: selectedDistrict != null ? (value) {
                    setDialogState(() {
                      selectedPanchayat = value;
                      selectedVillage = null;
                      selectedWard = null;
                    });
                  } : null,
                ),

                const SizedBox(height: 16),

                // Village Dropdown
                DropdownButtonFormField<String>(
                  value: selectedVillage,
                  decoration: InputDecoration(
                    labelText: 'Village',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
                    ),
                  ),
                  items: selectedPanchayat != null
                      ? LocationService.getVillages(selectedDistrict!, selectedPanchayat!).map((village) {
                    return DropdownMenuItem(
                      value: village,
                      child: Text(village),
                    );
                  }).toList()
                      : [],
                  onChanged: selectedPanchayat != null ? (value) {
                    setDialogState(() {
                      selectedVillage = value;
                      selectedWard = null;
                    });
                  } : null,
                ),

                const SizedBox(height: 16),

                // Ward Dropdown
                DropdownButtonFormField<String>(
                  value: selectedWard,
                  decoration: InputDecoration(
                    labelText: 'Ward',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
                    ),
                  ),
                  items: selectedVillage != null
                      ? LocationService.getWards(selectedDistrict!, selectedPanchayat!, selectedVillage!).map((ward) {
                    return DropdownMenuItem(
                      value: ward,
                      child: Text(ward),
                    );
                  }).toList()
                      : [],
                  onChanged: selectedVillage != null ? (value) {
                    setDialogState(() {
                      selectedWard = value;
                    });
                  } : null,
                ),

                const SizedBox(height: 16),

                // Time Field
                TextFormField(
                  controller: timeController,
                  decoration: InputDecoration(
                    labelText: 'Time',
                    hintText: 'HH:MM (e.g., 07:00)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Days Selection
                const Text('Select Days:', style: AppTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'].map((day) {
                    return FilterChip(
                      label: Text(day),
                      selected: selectedDays.contains(day),
                      onSelected: (selected) {
                        setDialogState(() {
                          if (selected) {
                            selectedDays.add(day);
                          } else {
                            selectedDays.remove(day);
                          }
                        });
                      },
                      selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                      checkmarkColor: AppTheme.primaryColor,
                    );
                  }).toList(),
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
              onPressed: () {
                if (selectedDistrict != null &&
                    selectedPanchayat != null &&
                    selectedVillage != null &&
                    selectedWard != null &&
                    selectedDays.isNotEmpty) {

                  if (isEdit) {
                    // Update existing schedule
                    final index = _schedules.indexWhere((s) => s['id'] == schedule!['id']);
                    if (index != -1) {
                      setState(() {
                        _schedules[index] = {
                          ...schedule!,
                          'district': selectedDistrict,
                          'panchayat': selectedPanchayat,
                          'village': selectedVillage,
                          'ward': selectedWard,
                          'days': selectedDays,
                          'time': timeController.text,
                        };
                      });
                    }
                  } else {
                    // Create new schedule
                    setState(() {
                      _schedules.add({
                        'id': DateTime.now().millisecondsSinceEpoch.toString(),
                        'district': selectedDistrict,
                        'panchayat': selectedPanchayat,
                        'village': selectedVillage,
                        'ward': selectedWard,
                        'days': selectedDays,
                        'time': timeController.text,
                        'status': 'Active',
                      });
                    });
                  }

                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Schedule ${isEdit ? 'updated' : 'created'} successfully!'),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill all fields and select at least one day'),
                      backgroundColor: AppTheme.errorColor,
                    ),
                  );
                }
              },
              child: Text(isEdit ? 'Update' : 'Create'),
            ),
          ],
        ),
      ),
    );
  }
}