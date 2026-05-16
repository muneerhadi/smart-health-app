import 'package:flutter/material.dart';

// Step 5 & 6: Receive and display heartRate passed via constructor
class DetailsPage extends StatelessWidget {
  final int heartRate;

  const DetailsPage({super.key, required this.heartRate});

  String get _statusLabel {
    if (heartRate < 60) return 'Bradycardia (Low)';
    if (heartRate <= 100) return 'Normal';
    return 'Tachycardia (High)';
  }

  Color get _statusColor {
    if (heartRate < 60) return const Color(0xFF64B5F6);
    if (heartRate <= 100) return const Color(0xFF00C8B4);
    return const Color(0xFFFF5C5C);
  }

  // Step 7: Navigate to Feedback Page
  void _goToFeedback(BuildContext context) {
    Navigator.pushNamed(context, '/feedback', arguments: heartRate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        iconTheme: const IconThemeData(color: Color(0xFF00C8B4)),
        title: const Text(
          'Health Details',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: const Color(0xFF00C8B4).withOpacity(0.2),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Header card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _statusColor.withOpacity(0.2),
                    _statusColor.withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _statusColor.withOpacity(0.4),
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite, color: _statusColor, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Received Heart Rate',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '$heartRate BPM',
                    style: TextStyle(
                      color: _statusColor,
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: _statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _statusLabel,
                      style: TextStyle(
                        color: _statusColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Section label
            const Text(
              'Analysis',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            // Detail cards
            _DetailRow(
              icon: Icons.speed,
              label: 'Heart Rate',
              value: '$heartRate BPM',
              color: _statusColor,
            ),
            const SizedBox(height: 10),
            _DetailRow(
              icon: Icons.thermostat,
              label: 'Body Temperature',
              value: '36.7 °C',
              color: const Color(0xFFFF8A65),
            ),
            const SizedBox(height: 10),
            _DetailRow(
              icon: Icons.air,
              label: 'Oxygen Saturation',
              value: '98%  SpO₂',
              color: const Color(0xFF64B5F6),
            ),
            const SizedBox(height: 10),
            _DetailRow(
              icon: Icons.compress,
              label: 'Blood Pressure',
              value: '120 / 80 mmHg',
              color: const Color(0xFF7C6EF8),
            ),

            const SizedBox(height: 28),

            // BPM range guide
            const Text(
              'BPM Reference',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            _RangeBar(
              label: 'Low  < 60',
              color: const Color(0xFF64B5F6),
              isActive: heartRate < 60,
            ),
            const SizedBox(height: 8),
            _RangeBar(
              label: 'Normal  60–100',
              color: const Color(0xFF00C8B4),
              isActive: heartRate >= 60 && heartRate <= 100,
            ),
            const SizedBox(height: 8),
            _RangeBar(
              label: 'High  > 100',
              color: const Color(0xFFFF5C5C),
              isActive: heartRate > 100,
            ),

            const SizedBox(height: 36),

            // Step 7: Navigate to Feedback
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _goToFeedback(context),
                icon: const Icon(Icons.rate_review_outlined),
                label: const Text(
                  'Give Feedback',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C8B4),
                  foregroundColor: const Color(0xFF0D1117),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white54, fontSize: 14),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _RangeBar extends StatelessWidget {
  final String label;
  final Color color;
  final bool isActive;

  const _RangeBar({
    required this.label,
    required this.color,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? color.withOpacity(0.15) : const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isActive ? color.withOpacity(0.6) : Colors.white12,
          width: isActive ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? color : Colors.white24,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              color: isActive ? color : Colors.white38,
              fontSize: 13,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          if (isActive) ...[
            const Spacer(),
            Icon(Icons.arrow_left, color: color, size: 18),
            Text(
              'Your range',
              style: TextStyle(color: color, fontSize: 12),
            ),
          ]
        ],
      ),
    );
  }
}
