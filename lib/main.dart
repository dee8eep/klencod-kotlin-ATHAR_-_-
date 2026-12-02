import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:video_player/video_player.dart';

const Color ink = Color(0xFF071B18);
const Color deep = Color(0xFF0D2A24);
const Color emerald = Color(0xFF176B52);
const Color mint = Color(0xFFB9D8C8);
const Color gold = Color(0xFFD8B875);
const Color paper = Color(0xFFF5F2E9);

void main() => runApp(const AtharApp());

class AtharApp extends StatefulWidget {
  const AtharApp({super.key});
  @override
  State<AtharApp> createState() => _AtharAppState();
}

class _AtharAppState extends State<AtharApp> {
  bool isDark = true;
  bool showHome = false;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: emerald,
      brightness: isDark ? Brightness.dark : Brightness.light,
      surface: isDark ? deep : paper,
    );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark ? ink : const Color(0xFFF4F1E8),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? ink : const Color(0xFFF4F1E8),
        foregroundColor: isDark ? paper : ink,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? deep : Colors.white,
        indicatorColor: gold.withValues(alpha: .22),
        labelTextStyle: WidgetStateProperty.all(
          TextStyle(color: isDark ? mint : ink, fontSize: 11),
        ),
      ),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أثر الذكر – ATHAR',
      theme: base.copyWith(
        textTheme: GoogleFonts.tajawalTextTheme(base.textTheme),
      ),
      home: showHome
          ? MainShell(
              isDark: isDark,
              onTheme: () => setState(() => isDark = !isDark),
            )
          : SplashPage(onDone: () => setState(() => showHome = true)),
    );
  }
}

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, required this.onDone});
  final VoidCallback onDone;
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..forward();
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(milliseconds: 2300), () {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ink,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.1,
                  colors: [Color(0xFF245B47), ink],
                ),
              ),
            ),
            Positioned(top: -75, left: -65, child: _orb(220)),
            Positioned(bottom: -100, right: -75, child: _orb(270)),
            Center(
              child: FadeTransition(
                opacity: controller,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 108,
                      height: 108,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: gold, width: 1.2),
                        color: Colors.white.withValues(alpha: .04),
                      ),
                      child: const Icon(Icons.spa_rounded,
                          color: gold, size: 55),
                    ),
                    const SizedBox(height: 22),
                    Text('أَثَرُ الذِّكْر',
                        style: GoogleFonts.amiri(
                            fontSize: 40,
                            color: paper,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text('A T H A R',
                        style: GoogleFonts.cinzel(
                            letterSpacing: 4, fontSize: 15, color: gold)),
                    const SizedBox(height: 18),
                    const Text('طمأنينةٌ تبدأ بذكر الله',
                        style: TextStyle(color: mint, fontSize: 16)),
                  ],
                ),
              ),
            ),
          ],
        ),
      );

  Widget _orb(double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: gold.withValues(alpha: .12)),
        ),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.isDark, required this.onTheme});
  final bool isDark;
  final VoidCallback onTheme;
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(onOpen: (value) => setState(() => index = value)),
      const TasbeehPage(),
      const PrayerPage(),
      const QuranPage(),
      MorePage(
        isDark: widget.isDark,
        onTheme: widget.onTheme,
      ),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          NavigationDestination(
              icon: Icon(Icons.fingerprint_rounded), label: 'التسبيح'),
          NavigationDestination(
              icon: Icon(Icons.mosque_rounded), label: 'الصلاة'),
          NavigationDestination(
              icon: Icon(Icons.menu_book_rounded), label: 'القرآن'),
          NavigationDestination(
              icon: Icon(Icons.grid_view_rounded), label: 'المزيد'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onOpen});
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        children: [
          Row(children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('السلام عليكم ورحمة الله',
                      style: TextStyle(color: mint, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('أهلاً بك في أثر الذكر', style: headingStyle(27)),
                ],
              ),
            ),
            const CircleAvatar(
              backgroundColor: Color(0x332E765C),
              child: Icon(Icons.auto_awesome, color: gold),
            ),
          ]),
          const SizedBox(height: 22),
          _HeroCard(onTap: () => onOpen(1)),
          const SizedBox(height: 24),
          sectionTitle('رفيق يومك'),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.48,
            children: [
              _HomeTile('القرآن الكريم', 'تلاوة وتدبر', Icons.menu_book, () => onOpen(3)),
              _HomeTile('مواقيت الصلاة', 'صلاتك نور يومك', Icons.access_time_filled, () => onOpen(2)),
              _HomeTile('القبلة', 'اتجاه القبلة', Icons.explore, () => _openFeature(context, 'القبلة', 'يلزم تفعيل الموقع ومستشعر البوصلة لحساب اتجاه القبلة بدقة على جهازك.')),
              _HomeTile('حصن المسلم', 'أذكار وأدعية', Icons.shield_moon, () => _openFeature(context, 'حصن المسلم', 'ستجد هنا أذكار الصباح والمساء والنوم وبعد الصلاة. أضفنا هيكل القسم، ويجب مراجعة النصوص ومصادرها قبل النشر.')),
              _HomeTile('صوتيات المشايخ', 'تلاوات ودروس', Icons.headphones, () => _openFeature(context, 'الصوتيات', 'القسم جاهز لإضافة ملفات صوتية مرخصة أو روابط رسمية للمشايخ والقراء.')),
              _HomeTile('قصص وروايات', 'سيرة وعبر', Icons.auto_stories, () => _openFeature(context, 'قصص وروايات', 'قسم للقصص والسيرة والعبر، مع ضرورة توثيق المصادر قبل اعتماد المحتوى.')),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: deep,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: gold.withValues(alpha: .22)),
            ),
            child: Column(children: [
              sectionTitle('ذكر اليوم'),
              Text('سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.amiri(fontSize: 27, color: gold)),
              const SizedBox(height: 6),
              const Text('اجعل ذكر الله رفيق قلبك ولسانك',
                  style: TextStyle(color: mint)),
            ]),
          ),
        ],
      );
}

class _HomeTile extends StatelessWidget {
  const _HomeTile(this.title, this.subtitle, this.icon, this.onTap);
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
        color: deep,
        borderRadius: BorderRadius.circular(19),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(19),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: gold, size: 27),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title,
                      style: const TextStyle(
                          color: paper, fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(subtitle,
                      style: const TextStyle(color: mint, fontSize: 11)),
                ]),
              ],
            ),
          ),
        ),
      );
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
        color: emerald,
        borderRadius: BorderRadius.circular(25),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(25),
          child: Container(
            height: 184,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF28664F), Color(0xFF102D25)],
              ),
              border: Border.all(color: gold.withValues(alpha: .35)),
            ),
            child: Stack(children: [
              Positioned(
                right: -8,
                bottom: -28,
                child: Icon(Icons.spa_rounded,
                    size: 155, color: Colors.white.withValues(alpha: .06)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('مساحة سكينة', style: TextStyle(color: mint)),
                  const SizedBox(height: 8),
                  Text('ابدأ أثرك\nبذكر الله',
                      style: GoogleFonts.amiri(
                          fontSize: 30,
                          height: 1.15,
                          color: paper,
                          fontWeight: FontWeight.bold)),
                  const Spacer(),
                  const Row(children: [
                    Text('ابدأ التسبيح',
                        style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, color: gold, size: 18),
                  ]),
                ],
              ),
            ]),
          ),
        ),
      );
}

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});
  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  final stt.SpeechToText speech = stt.SpeechToText();
  final List<String> videos = List.generate(6, (i) => 'assets/videos/scene_0${i + 1}.mp4');
  int count = 0;
  int goal = 33;
  int scene = 0;
  bool listening = false;
  bool busy = false;
  String phrase = 'سبحان الله';
  DateTime lastCounted = DateTime.fromMillisecondsSinceEpoch(0);
  String speechStatus = 'اضغط للاستماع وقل: سبحان الله';

  @override
  void initState() {
    super.initState();
    _loadCount();
  }

  Future<void> _loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      count = prefs.getInt('athar_count') ?? 0;
      scene = ((count ~/ 10) % videos.length);
    });
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('athar_count', count);
  }

  String _normalize(String value) => value
      .replaceAll(RegExp('[أإآٱ]'), 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll(RegExp(r'[ًٌٍَُِّْـ]'), '')
      .replaceAll(RegExp(r'[^ء-ي\s]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  Future<void> _startListening() async {
    if (busy || listening) return;
    setState(() => busy = true);
    try {
      final available = await speech.initialize(
        onStatus: (status) {
          if (!mounted) return;
          if (status == 'notListening' || status == 'done') {
            setState(() => listening = false);
          }
        },
        onError: (error) {
          if (!mounted) return;
          setState(() {
            listening = false;
            speechStatus = 'تعذر التعرف على الصوت: ${error.errorMsg}';
          });
        },
      );
      if (!mounted) return;
      if (!available) {
        setState(() => speechStatus = 'خدمة التعرف على الصوت غير متاحة على هذا الجهاز.');
        return;
      }
      setState(() {
        listening = true;
        speechStatus = 'أنا أستمع… قل الذكر بوضوح';
      });
      await speech.listen(
        localeId: 'ar',
        listenFor: const Duration(minutes: 1),
        pauseFor: const Duration(seconds: 3),
        partialResults: false,
        onResult: (result) {
          final recognized = _normalize(result.recognizedWords);
          final target = _normalize(phrase);
          final now = DateTime.now();
          final isMatch = recognized == target || recognized.contains(target);
          if (isMatch && now.difference(lastCounted).inMilliseconds > 1800) {
            lastCounted = now;
            _increment();
            if (mounted) setState(() => speechStatus = 'تم احتساب الذكر ✓');
          }
        },
      );
    } catch (_) {
      if (mounted) setState(() => speechStatus = 'حدث خطأ في تشغيل الميكروفون.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _stopListening() async {
    await speech.stop();
    if (mounted) setState(() => listening = false);
  }

  void _increment() {
    setState(() {
      count++;
      scene = ((count ~/ 10) % videos.length);
    });
    _persist();
  }

  Future<void> _reset() async {
    setState(() {
      count = 0;
      scene = 0;
    });
    await _persist();
  }

  @override
  void dispose() {
    speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(children: [
            Expanded(child: Text('مساحة التسبيح', style: headingStyle(27))),
            IconButton(
              tooltip: 'إعادة العداد',
              onPressed: _reset,
              icon: const Icon(Icons.restart_alt_rounded, color: gold),
            ),
          ]),
          const SizedBox(height: 12),
          VideoScene(asset: videos[scene]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: deep,
              borderRadius: BorderRadius.circular(23),
              border: Border.all(color: gold.withValues(alpha: .23)),
            ),
            child: Column(children: [
              DropdownButton<String>(
                value: phrase,
                dropdownColor: deep,
                underline: const SizedBox.shrink(),
                style: GoogleFonts.amiri(color: gold, fontSize: 24),
                items: const [
                  DropdownMenuItem(value: 'سبحان الله', child: Text('سبحان الله')),
                  DropdownMenuItem(value: 'الحمد لله', child: Text('الحمد لله')),
                  DropdownMenuItem(value: 'الله أكبر', child: Text('الله أكبر')),
                  DropdownMenuItem(value: 'أستغفر الله', child: Text('أستغفر الله')),
                ],
                onChanged: listening ? null : (value) => setState(() => phrase = value ?? phrase),
              ),
              Text('$count',
                  style: GoogleFonts.cinzel(
                      fontSize: 56, color: paper, fontWeight: FontWeight.w600)),
              Text('من $goal تسبيحة', style: const TextStyle(color: mint)),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: LinearProgressIndicator(
                  value: (count % goal) / goal,
                  minHeight: 7,
                  backgroundColor: Colors.white10,
                  color: gold,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                children: [33, 100, 300]
                    .map((value) => ChoiceChip(
                          label: Text('$value'),
                          selected: goal == value,
                          onSelected: (_) => setState(() => goal = value),
                        ))
                    .toList(),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: busy ? null : (listening ? _stopListening : _startListening),
            icon: Icon(listening ? Icons.stop_rounded : Icons.mic_rounded),
            label: Text(busy ? 'جارٍ التحضير…' : listening ? 'إيقاف الاستماع' : 'ابدأ الذكر بصوتك'),
            style: FilledButton.styleFrom(
              backgroundColor: listening ? const Color(0xFF9D5145) : emerald,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
          const SizedBox(height: 8),
          Text(speechStatus,
              textAlign: TextAlign.center,
              style: const TextStyle(color: mint, fontSize: 12)),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _increment,
            icon: const Icon(Icons.add),
            label: const Text('زيادة يدوية'),
          ),
          const SizedBox(height: 8),
          const Text(
            'تنبيه: التعرف الصوتي يعتمد على خدمة الهاتف واللغة المدعومة والاتصال أحياناً. راجع العداد بعد كل ذكر، ولا يعمل الاستماع في الخلفية.',
            textAlign: TextAlign.center,
            style: TextStyle(color: mint, fontSize: 11),
          ),
        ],
      );
}

class VideoScene extends StatefulWidget {
  const VideoScene({super.key, required this.asset});
  final String asset;
  @override
  State<VideoScene> createState() => _VideoSceneState();
}

class _VideoSceneState extends State<VideoScene> {
  VideoPlayerController? controller;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    final next = VideoPlayerController.asset(widget.asset);
    controller = next;
    try {
      await next.initialize();
      await next.setLooping(true);
      await next.setVolume(0);
      await next.play();
      if (mounted) setState(() {});
    } catch (_) {
      if (mounted) setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant VideoScene oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.asset != widget.asset) {
      final old = controller;
      controller = null;
      old?.dispose();
      _initVideo();
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = controller;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        height: 190,
        width: double.infinity,
        child: current != null && current.value.isInitialized
            ? FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: current.value.size.width,
                  height: current.value.size.height,
                  child: VideoPlayer(current),
                ),
              )
            : Container(
                color: deep,
                child: const Center(
                  child: Icon(Icons.spa_rounded, color: gold, size: 48),
                ),
              ),
      ),
    );
  }
}

class PrayerPage extends StatelessWidget {
  const PrayerPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('الصلاة والقبلة', style: headingStyle(27)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(23),
              gradient: const LinearGradient(colors: [Color(0xFF245B47), deep]),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('مواقيت الصلاة', style: TextStyle(color: mint)),
                SizedBox(height: 8),
                Text('فعّل الموقع لحساب المواقيت',
                    style: TextStyle(color: paper, fontSize: 21, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('لا نعرض أوقاتاً تقديرية حتى لا تختلط عليك بمواقيت الصلاة الصحيحة.',
                    style: TextStyle(color: mint, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _ActionCard(
            icon: Icons.explore_rounded,
            title: 'اتجاه القبلة',
            subtitle: 'يتطلب الموقع والبوصلة في الهاتف',
            onTap: () => _openFeature(context, 'القبلة', 'هذه النسخة تعرض صفحة تعريفية فقط. يلزم ربط مستشعر البوصلة وخدمة الموقع قبل إعطاء اتجاه حقيقي.'),
          ),
          _ActionCard(
            icon: Icons.notifications_active_rounded,
            title: 'الأذان والتنبيهات',
            subtitle: 'إعداد تنبيهات الصلوات',
            onTap: () => _openFeature(context, 'الأذان', 'يلزم أولاً دمج محرك مواقيت موثوق ثم خدمة إشعارات محلية وملفات أذان مرخصة. لم نضع تنبيهات وهمية في هذه النسخة.'),
          ),
        ],
      );
}

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});
  static const List<String> surahs = [
    'الفاتحة','البقرة','آل عمران','النساء','المائدة','الأنعام','الأعراف','الأنفال',
    'التوبة','يونس','هود','يوسف','الرعد','إبراهيم','الحجر','النحل','الإسراء',
    'الكهف','مريم','طه','الأنبياء','الحج','المؤمنون','النور','الفرقان','الشعراء',
    'النمل','القصص','العنكبوت','الروم','لقمان','السجدة','الأحزاب','سبأ','فاطر',
    'يس','الصافات','ص','الزمر','غافر','فصلت','الشورى','الزخرف','الدخان','الجاثية',
    'الأحقاف','محمد','الفتح','الحجرات','ق','الذاريات','الطور','النجم','القمر',
    'الرحمن','الواقعة','الحديد','المجادلة','الحشر','الممتحنة','الصف','الجمعة',
    'المنافقون','التغابن','الطلاق','التحريم','الملك','القلم','الحاقة','المعارج',
    'نوح','الجن','المزمل','المدثر','القيامة','الإنسان','المرسلات','النبأ',
    'النازعات','عبس','التكوير','الانفطار','المطففين','الانشقاق','البروج','الطارق',
    'الأعلى','الغاشية','الفجر','البلد','الشمس','الليل','الضحى','الشرح','التين',
    'العلق','القدر','البينة','الزلزلة','العاديات','القارعة','التكاثر','العصر',
    'الهمزة','الفيل','قريش','الماعون','الكوثر','الكافرون','النصر','المسد','الإخلاص','الفلق','الناس'
  ];

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('القرآن الكريم', style: headingStyle(27)),
          const SizedBox(height: 5),
          const Text('فهرس السور – اختر سورة للمتابعة', style: TextStyle(color: mint)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(19)),
            child: const Row(children: [
              Icon(Icons.menu_book_rounded, color: gold, size: 30),
              SizedBox(width: 12),
              Expanded(child: Text('القرآن الكريم\nفهرس السور الـ 114', style: TextStyle(color: paper, fontWeight: FontWeight.bold))),
            ]),
          ),
          const SizedBox(height: 12),
          ...surahs.asMap().entries.map((entry) => Card(
                color: deep,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: emerald.withValues(alpha: .25),
                    child: Text('${entry.key + 1}', style: const TextStyle(color: gold)),
                  ),
                  title: Text('سورة ${entry.value}', style: const TextStyle(color: paper)),
                  trailing: const Icon(Icons.chevron_left, color: gold),
                  onTap: () => _openFeature(context, 'سورة ${entry.value}', 'هذا فهرس للسور فقط في النسخة الحالية. لم نضمّن نصاً قرآنياً أو تلاوة غير موثقة. يلزم ربط مصدر قرآني موثوق ومعتمد قبل النشر.'),
                ),
              )),
        ],
      );
}

class MorePage extends StatelessWidget {
  const MorePage({super.key, required this.isDark, required this.onTheme});
  final bool isDark;
  final VoidCallback onTheme;
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('المزيد من أثر', style: headingStyle(27)),
          const SizedBox(height: 14),
          _ActionCard(icon: Icons.shield_moon_rounded, title: 'حصن المسلم', subtitle: 'أذكار الصباح والمساء والنوم', onTap: () => _openFeature(context, 'حصن المسلم', 'قسم مخصص للأذكار اليومية. يجب إدراج النصوص مع تخريجها ومراجعتها قبل إصدار التطبيق النهائي.')),
          _ActionCard(icon: Icons.auto_stories_rounded, title: 'روايات وقصص دينية', subtitle: 'السيرة وقصص الأنبياء والعبر', onTap: () => _openFeature(context, 'قصص وروايات', 'قسم للقراءة والاستماع إلى محتوى ديني موثق.')),
          _ActionCard(icon: Icons.headphones_rounded, title: 'صوتيات المشايخ', subtitle: 'تلاوات ودروس ومحاضرات', onTap: () => _openFeature(context, 'الصوتيات', 'أضف هنا روابط رسمية أو ملفات تملك حق استخدامها. لا توجد تسجيلات صوتية مضمّنة حالياً.')),
          SwitchListTile(
            value: isDark,
            onChanged: (_) => onTheme(),
            secondary: const Icon(Icons.dark_mode_rounded, color: gold),
            title: const Text('الوضع الليلي'),
            subtitle: const Text('تبديل المظهر الداكن والفاتح'),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: deep,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: gold.withValues(alpha: .22)),
            ),
            child: Column(children: [
              const Icon(Icons.spa_rounded, color: gold, size: 38),
              const SizedBox(height: 10),
              Text('أثر الذكر – ATHAR', style: GoogleFonts.amiri(color: paper, fontSize: 25)),
              const Text('إعداد وتطوير', style: TextStyle(color: mint)),
              const SizedBox(height: 4),
              const Text('صالحي حسام', style: TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 12),
              const Text('نسأل الله أن يجعله عملاً نافعاً وأثراً طيباً', textAlign: TextAlign.center, style: TextStyle(color: mint, fontSize: 12)),
              const SizedBox(height: 6),
              const Text('الإصدار 1.0.1', style: TextStyle(color: mint, fontSize: 10)),
            ]),
          ),
        ],
      );
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
        color: deep,
        margin: const EdgeInsets.only(bottom: 9),
        child: ListTile(
          onTap: onTap,
          leading: Icon(icon, color: gold, size: 27),
          title: Text(title, style: const TextStyle(color: paper, fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle, style: const TextStyle(color: mint, fontSize: 11)),
          trailing: const Icon(Icons.chevron_left, color: gold),
        ),
      );
}

TextStyle headingStyle(double size) => GoogleFonts.amiri(
      fontSize: size,
      fontWeight: FontWeight.bold,
      color: paper,
    );

Widget sectionTitle(String title) => Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(title,
            style: GoogleFonts.amiri(fontSize: 22, color: gold, fontWeight: FontWeight.bold)),
      ),
    );

void _openFeature(BuildContext context, String title, String description) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: deep,
      title: Text(title, style: const TextStyle(color: gold)),
      content: Text(description, style: const TextStyle(color: paper, height: 1.5)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('حسناً'),
        ),
      ],
    ),
  );
}
