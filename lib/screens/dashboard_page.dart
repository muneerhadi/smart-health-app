import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Step 9: Variable to capture the result returned from FeedbackPage
  String? _feedbackResult;
  Color _feedbackColor = Colors.transparent;

  // Step 3 & 9: Navigate to HeartRatePage and await the result
  Future<void> _startMonitoring() async {
    // Using named route (Bonus Task)
    final result = await Navigator.pushNamed(context, '/heart-rate');

    // Step 10: Display the returned result
    if (result != null && mounted) {
      setState(() {
        _feedbackResult = result as String;
        _feedbackColor = _feedbackResult == 'Good'
            ? const Color(0xFF00C8B4)
            : const Color(0xFFFF5C5C);
      });

      // Also print to console (Step 10)
      print('Feedback received from route: $_feedbackResult');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        title: const Text(
          'Smart Health Monitor',
          style: TextStyle(
            color: Color(0xFF00C8B4),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: const Color(0xFF00C8B4).withOpacity(0.3),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Heart icon with glow
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF161B22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00C8B4).withOpacity(0.35),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.favorite,
                  size: 55,
                  color: Color(0xFFFF5C5C),
                ),
              ),

              const SizedBox(height: 28),

              // Title
              const Text(
                'Dashboard',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Monitor your vitals in real-time',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 40),

              // Step 10: Show feedback result if available
              if (_feedbackResult != null)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22, vertical: 14),
                  decoration: BoxDecoration(
                    color: _feedbackColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _feedbackColor.withOpacity(0.6),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _feedbackResult == 'Good'
                            ? Icons.check_circle_outline
                            : Icons.warning_amber_rounded,
                        color: _feedbackColor,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Health Status: $_feedbackResult',
                        style: TextStyle(
                          color: _feedbackColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

              if (_feedbackResult != null) const SizedBox(height: 28),

              // Start button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _startMonitoring,
                  icon: const Icon(Icons.monitor_heart_outlined),
                  label: const Text(
                    'Start Monitoring',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C8B4),
                    foregroundColor: const Color(0xFF0D1117),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 6,
                    shadowColor:
                        const Color(0xFF00C8B4).withOpacity(0.5),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Info cards row
              Row(
                children: [
                  _InfoCard(
                    icon: Icons.directions_run,
                    label: 'Steps',
                    value: '8,432',
                    color: const Color(0xFF7C6EF8),
                  ),
                  const SizedBox(width: 12),
                  _InfoCard(
                    icon: Icons.local_fire_department,
                    label: 'Calories',
                    value: '512',
                    color: const Color(0xFFFF8A65),
                  ),
                  const SizedBox(width: 12),
                  _InfoCard(
                    icon: Icons.bedtime_outlined,
                    label: 'Sleep',
                    value: '7.2h',
                    color: const Color(0xFF64B5F6),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: color.withOpacity(0.25),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.45),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
