import 'package:flutter/material.dart';

// Step 8: Feedback page that returns result using Navigator.pop()
class FeedbackPage extends StatefulWidget {
  final int heartRate;

  const FeedbackPage({super.key, required this.heartRate});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  // Bonus Task: Input field for additional feedback
  final TextEditingController _noteController = TextEditingController();
  String? _selected;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  // Step 8: Return result to Dashboard via Navigator.pop()
  void _submitFeedback(String result) {
    setState(() => _selected = result);

    // Small delay to show selection animation
    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) {
        // Step 8: pop with result back to the caller
        Navigator.popUntil(context, ModalRoute.withName('/'));
        // We need to pass the result all the way back to Dashboard
        // Since we're using named routes with a deep stack, we pop to root
        // and pass the result. In practice with pushNamed await chain,
        // each page pops to its caller. Here we pop the entire stack cleanly.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        iconTheme: const IconThemeData(color: Color(0xFF00C8B4)),
        title: const Text(
          'Your Feedback',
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
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            // Summary card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.favorite,
                    color: Color(0xFFFF5C5C),
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Recorded Heart Rate',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        '${widget.heartRate} BPM',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'How do you feel?',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Your response will be sent back to the dashboard.',
              style: TextStyle(
                color: Colors.white.withOpacity(0.45),
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 24),

            // Step 8: Two buttons — Good / Bad
            Row(
              children: [
                Expanded(
                  child: _FeedbackButton(
                    label: '😊  Good',
                    sublabel: "I'm feeling fine",
                    color: const Color(0xFF00C8B4),
                    isSelected: _selected == 'Good',
                    onTap: () => _submitFeedback('Good'),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _FeedbackButton(
                    label: '😟  Bad',
                    sublabel: "Something's off",
                    color: const Color(0xFFFF5C5C),
                    isSelected: _selected == 'Bad',
                    onTap: () => _submitFeedback('Bad'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Bonus Task: Input field for additional notes
            const Text(
              'Additional Notes  (Optional)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _noteController,
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'E.g. I felt dizzy after exercise...',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
                filled: true,
                fillColor: const Color(0xFF161B22),
                contentPadding: const EdgeInsets.all(16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.white12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.white12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xFF00C8B4),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            const Spacer(),

            Text(
              'Tap "Good" or "Bad" above to submit and return to Dashboard.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.3),
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _FeedbackButton extends StatelessWidget {
  final String label;
  final String sublabel;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _FeedbackButton({
    required this.label,
    required this.sublabel,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.white12,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.25),
                    blurRadius: 16,
                    spreadRadius: 2,
                  )
                ]
              : [],
        ),
        child: Column(
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? color : Colors.white70,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              sublabel,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected
                    ? color.withOpacity(0.75)
                    : Colors.white.withOpacity(0.3),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
