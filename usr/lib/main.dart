import 'package:flutter/material.dart';

void main() {
  runApp(const JobMatcherApp());
}

class JobMatcherApp extends StatelessWidget {
  const JobMatcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fresher Job Matcher',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/jobs': (context) => const JobListScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Matcher'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.description, size: 80, color: Colors.deepPurple),
              const SizedBox(height: 24),
              Text(
                'Find Fresher Openings',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Upload your resume or enter your skills to discover top entry-level roles perfectly matched for you.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/jobs');
                },
                icon: const Icon(Icons.upload_file),
                label: const Text('Upload Resume'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/jobs');
                },
                child: const Text('Or view all fresher jobs'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class JobListScreen extends StatelessWidget {
  const JobListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = [
      {
        'title': 'Junior Flutter Developer',
        'company': 'TechNova Solutions',
        'location': 'Remote / Bangalore',
        'type': 'Full-time',
        'salary': '\$40k - \$60k',
      },
      {
        'title': 'Software Engineer (Fresher)',
        'company': 'GlobalSystems Inc.',
        'location': 'Pune, India',
        'type': 'Full-time',
        'salary': '\$35k - \$50k',
      },
      {
        'title': 'Frontend Intern',
        'company': 'Creative Web Agency',
        'location': 'Remote',
        'type': 'Internship',
        'salary': 'Stipend',
      },
      {
        'title': 'Entry Level Data Analyst',
        'company': 'DataCorp',
        'location': 'Mumbai, India',
        'type': 'Full-time',
        'salary': '\$30k - \$45k',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Matched Openings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: jobs.length,
        itemBuilder: (context, index) {
          final job = jobs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job['title']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    job['company']!,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.deepPurple.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(job['location']!, style: const TextStyle(color: Colors.grey)),
                      const Spacer(),
                      Chip(
                        label: Text(job['type']!),
                        backgroundColor: Colors.deepPurple.shade50,
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
