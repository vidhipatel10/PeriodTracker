import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({Key? key}) : super(key: key);

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Simple data model for onboarding answers
  final Map<String, dynamic> _answers = {};

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      setState(() => _currentPage++);
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      // After last page, navigate to home (or login if not authenticated)
      // Here we simply go to '/' for demo purposes
      context.go('/');
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      setState(() => _currentPage--);
      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  List<Widget> get _pages => [
        _buildAgePage(),
        _buildWeightPage(),
        _buildHeightPage(),
        _buildMenstruatePage(),
        _buildTrackPeriodPage(),
        _buildCycleInfoPage(),
        _buildGoalsPage(),
      ];

  Widget _buildProgressIndicator() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_pages.length, (index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _currentPage == index ? const Color(0xFFD94F70) : const Color(0xFFE0E0E0),
            ),
          );
        }),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to CycleCare'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            _buildProgressIndicator(),
            const SizedBox(height: 16),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: _pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    OutlinedButton(
                      onPressed: _prevPage,
                      child: const Text('Back'),
                    ),
                  ElevatedButton(
                    onPressed: _nextPage,
                    child: Text(_currentPage == _pages.length - 1 ? 'Finish' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----- Individual step widgets -----
  Widget _buildAgePage() {
    final controller = TextEditingController(text: _answers['age']?.toString() ?? '');
    return _formStep(
      title: 'Your Age',
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'Age',
          border: OutlineInputBorder(),
        ),
        onChanged: (v) => _answers['age'] = int.tryParse(v),
      ),
    );
  }

  Widget _buildWeightPage() {
    final controller = TextEditingController(text: _answers['weight']?.toString() ?? '');
    return _formStep(
      title: 'Weight (kg)',
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'Weight',
          border: OutlineInputBorder(),
        ),
        onChanged: (v) => _answers['weight'] = double.tryParse(v),
      ),
    );
  }

  Widget _buildHeightPage() {
    final controller = TextEditingController(text: _answers['height']?.toString() ?? '');
    return _formStep(
      title: 'Height (cm)',
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'Height',
          border: OutlineInputBorder(),
        ),
        onChanged: (v) => _answers['height'] = double.tryParse(v),
      ),
    );
  }

  Widget _buildMenstruatePage() {
    return _formStep(
      title: 'Do you currently menstruate?',
      child: Column(
        children: ['Yes', 'No', 'Prefer not to say']
            .map((opt) => RadioListTile<String>(
                  title: Text(opt),
                  value: opt,
                  groupValue: _answers['menstruate'] as String?,
                  onChanged: (v) => setState(() => _answers['menstruate'] = v),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildTrackPeriodPage() {
    return _formStep(
      title: 'Do you currently track your periods?',
      child: Column(
        children: ['Yes, regularly', 'Sometimes', 'No', "I'm not sure"]
            .map((opt) => RadioListTile<String>(
                  title: Text(opt),
                  value: opt,
                  groupValue: _answers['trackPeriod'] as String?,
                  onChanged: (v) => setState(() => _answers['trackPeriod'] = v),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildCycleInfoPage() {
    // Show only if they track periods
    if (_answers['trackPeriod'] != 'Yes, regularly') {
      return const Center(child: Text('Skipping cycle details because you do not track periods.'));
    }
    final cycleLenCtrl = TextEditingController(text: _answers['cycleLength']?.toString() ?? '');
    final periodDurCtrl = TextEditingController(text: _answers['periodDuration']?.toString() ?? '');
    final lastStartCtrl = TextEditingController(text: _answers['lastStartDate']?.toString() ?? '');
    return _formStep(
      title: 'Typical Cycle Details',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          TextField(
            controller: cycleLenCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Typical cycle length (days)', border: OutlineInputBorder()),
            onChanged: (v) => _answers['cycleLength'] = int.tryParse(v),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: periodDurCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Typical period duration (days)', border: OutlineInputBorder()),
            onChanged: (v) => _answers['periodDuration'] = int.tryParse(v),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: lastStartCtrl,
            decoration: const InputDecoration(labelText: 'Last period start date (YYYY-MM-DD)', border: OutlineInputBorder()),
            onChanged: (v) => _answers['lastStartDate'] = v,
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsPage() {
    const options = [
      'Track my period',
      'Understand my cycle',
      'Predict my next period',
      'Track ovulation',
      'Understand fertile days',
      'Track symptoms',
      'Track mood',
      'Monitor blood loss',
      'Check anemia risk',
      'Learn about menstrual health',
      'Improve wellbeing',
    ];
    final selected = Set<String>.from(_answers['goals'] ?? []);
    return _formStep(
      title: 'What are your goals?',
      child: Column(
        children: options
            .map((opt) => CheckboxListTile(
                  title: Text(opt),
                  value: selected.contains(opt),
                  onChanged: (bool? val) {
                    setState(() {
                      if (val == true) {
                        selected.add(opt);
                      } else {
                        selected.remove(opt);
                      }
                      _answers['goals'] = selected.toList();
                    });
                  },
                ))
            .toList(),
      ),
    );
  }

  Widget _formStep({required String title, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: const Color(0xFFD94F70)),
          ),
          const SizedBox(height: 12),
          Expanded(child: SingleChildScrollView(child: child)),
        ],
      ),
    );
  }
}
