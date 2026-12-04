import 'package:flutter/material.dart';

void main() => runApp(const AhmedSocialAI());

class AhmedSocialAI extends StatelessWidget {
  const AhmedSocialAI({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF090D25);
    const purple = Color(0xFF8B5CF6);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AHMED SOCIAL AI',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
          surface: const Color(0xFF141A38),
        ),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: DashboardPage(),
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selected = 0;
  final pages = const [
    'لوحة التحكم',
    'الحسابات المرتبطة',
    'التعليقات الذكية',
    'إنشاء منشور',
    'جدولة النشر',
    'التحليلات',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AHMED SOCIAL AI', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
            Text('مساعدك الذكي لإدارة منصاتك', style: TextStyle(fontSize: 11, color: Colors.white60)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          const Padding(
            padding: EdgeInsetsDirectional.only(end: 16),
            child: CircleAvatar(child: Icon(Icons.person_outline)),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              const ListTile(
                leading: Icon(Icons.auto_awesome, color: Color(0xFF9B7BFF), size: 32),
                title: Text('AHMED SOCIAL AI', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('إدارة ذكية من مكان واحد'),
              ),
              const Divider(),
              for (int i = 0; i < pages.length; i++)
                ListTile(
                  selected: selected == i,
                  leading: Icon(_icons[i]),
                  title: Text(pages[i]),
                  onTap: () => setState(() { selected = i; Navigator.pop(context); }),
                ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('نسخة تأسيسية — ربط المنصات قيد التطوير',
                    style: TextStyle(color: Colors.white54, fontSize: 11)),
              ),
            ],
          ),
        ),
      ),
      body: selected == 0 ? _dashboard() : _section(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => selected = 3),
        icon: const Icon(Icons.add),
        label: const Text('منشور جديد'),
      ),
    );
  }

  static const _icons = [
    Icons.dashboard_outlined, Icons.link, Icons.forum_outlined,
    Icons.edit_note, Icons.calendar_month, Icons.insights
  ];

  Widget _dashboard() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF5435B8), Color(0xFF1265B5)]),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome, size: 32),
              SizedBox(height: 12),
              Text('كل منصاتك في مكان واحد', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('جهّز المحتوى، نظّم النشر، وتابع التفاعل من لوحة واحدة.'),
              SizedBox(height: 14),
              Text('ابدأ بربط حساباتك', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text('نظرة عامة', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Row(children: [
          Expanded(child: MetricCard(label: 'المشاهدات', value: '—', icon: Icons.visibility)),
          SizedBox(width: 10),
          Expanded(child: MetricCard(label: 'التفاعلات', value: '—', icon: Icons.favorite_border)),
        ]),
        const SizedBox(height: 10),
        const Row(children: [
          Expanded(child: MetricCard(label: 'التعليقات', value: '—', icon: Icons.chat_bubble_outline)),
          SizedBox(width: 10),
          Expanded(child: MetricCard(label: 'المنشورات المجدولة', value: '0', icon: Icons.schedule)),
        ]),
        const SizedBox(height: 20),
        const Text('أدواتك الذكية', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        FeatureTile(icon: Icons.reply_all, title: 'الرد على التعليقات', subtitle: 'اقتراح ردود مناسبة مع خيار المراجعة قبل الإرسال', onTap: () => setState(() => selected = 2)),
        FeatureTile(icon: Icons.auto_fix_high, title: 'مساعد المحتوى', subtitle: 'عناوين وأوصاف ووسوم مخصصة لكل منصة', onTap: () => setState(() => selected = 3)),
        FeatureTile(icon: Icons.calendar_month, title: 'جدولة النشر', subtitle: 'خطط منشوراتك مسبقاً من الخادم السحابي', onTap: () => setState(() => selected = 4)),
        FeatureTile(icon: Icons.query_stats, title: 'تحليل الأداء', subtitle: 'افهم نتائج منشوراتك وحسّن خطتك', onTap: () => setState(() => selected = 5)),
        const SizedBox(height: 70),
      ],
    );
  }

  Widget _section() {
    final descriptions = [
      '',
      'اربط حساباتك من خلال التفويض الرسمي والآمن لكل منصة. لا تدخل كلمة مرور حسابك هنا.',
      'ستظهر التعليقات بعد تفعيل ربط المنصة. يمكنك إعداد نبرة الرد ومراجعته قبل الإرسال.',
      'اكتب فكرة الفيديو وحدد المنصة لتحصل على مسودة عنوان ووصف وهاشتاغات.',
      'أنشئ جدولاً زمنياً. النشر الفعلي يتطلب تفعيل صلاحيات المنصة وربط الخادم.',
      'ستعرض هذه الصفحة بيانات الأداء المتاحة من الحسابات المرتبطة.',
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(pages[selected], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(descriptions[selected], style: const TextStyle(color: Colors.white70, height: 1.7)),
        const SizedBox(height: 24),
        if (selected == 1) ...[
          _platformButton('Instagram', const Color(0xFFE1306C), Icons.camera_alt_outlined),
          _platformButton('TikTok', Colors.white, Icons.music_note),
          _platformButton('YouTube', const Color(0xFFFF0033), Icons.play_circle_outline),
          _platformButton('Facebook', const Color(0xFF1877F2), Icons.facebook),
        ] else if (selected == 3) ...[
          const TextField(maxLines: 5, decoration: InputDecoration(labelText: 'اكتب فكرة الفيديو أو محتواه', border: OutlineInputBorder(), hintText: 'مثال: فيديو قصير عن...')),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: 'TikTok',
            decoration: const InputDecoration(labelText: 'المنصة', border: OutlineInputBorder()),
            items: ['TikTok', 'Instagram', 'YouTube Shorts', 'Facebook', 'كل المنصات']
                .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (_) {},
          ),
          const SizedBox(height: 14),
          FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.auto_awesome), label: const Text('إنشاء اقتراح المحتوى')),
        ] else if (selected == 4) ...[
          FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('إضافة منشور إلى الجدول')),
        ] else if (selected == 2) ...[
          SwitchListTile(value: false, onChanged: (_) {}, title: const Text('تفعيل الرد التلقائي'), subtitle: const Text('غير متاح قبل ربط المنصة ومراجعة الصلاحيات')),
          const ListTile(leading: Icon(Icons.shield_outlined), title: Text('وضع آمن'), subtitle: Text('ابدأ باقتراح الردود ومراجعتها يدوياً.')),
        ] else ...[
          const Center(child: Icon(Icons.insights, size: 64, color: Color(0xFF9B7BFF))),
          const Center(child: Text('ستظهر الإحصائيات بعد ربط الحسابات')),
        ],
      ],
    );
  }

  Widget _platformButton(String name, Color color, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color, size: 30),
        title: Text(name),
        subtitle: const Text('ربط رسمي — يحتاج إعداد OAuth وموافقة المنصة'),
        trailing: const Icon(Icons.lock_outline),
        onTap: () {},
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const MetricCard({super.key, required this.label, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: const Color(0xFF9B7BFF)),
        const SizedBox(height: 10),
        Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white60)),
      ]),
    ),
  );
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const FeatureTile({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: CircleAvatar(backgroundColor: const Color(0x332B8BFF), child: Icon(icon, color: const Color(0xFFB69BFF))),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_left),
      onTap: onTap,
    ),
  );
}
