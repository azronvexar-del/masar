import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// تعليمات وغرامات المترو — Instructions & fines.
///
/// Fine values follow the fines list of the National Authority for
/// Tunnels / Egyptian Company for Metro Management & Operation as
/// published for the three lines (checked December 2026). Values can
/// change; the signs inside stations are the final reference.
class InstructionsPage extends StatelessWidget {
  const InstructionsPage({super.key});

  static const String _sourceUrl = 'https://cairometro.gov.eg/en/passengers/7';

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          'التعليمات والغرامات',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            _sectionTitle(Icons.info_outline_rounded, 'تعليمات الركوب'),
            _card(context, const [
              'اشتري تذكرة مناسبة لعدد محطات رحلتك قبل ما تدخل، واحتفظ بيها لحد ما تخرج من محطة الوصول.',
              'أقصى مدة للبقاء داخل المحطة بعد عبور البوابات ساعتين.',
              'التذكرة الواحدة لرحلة واحدة بس، ما ينفعش تستخدمها ذهاب وعودة.',
              'عربة السيدات مخصصة للسيدات في الأوقات المعلنة، التزم بيها.',
              'الأولوية في الجلوس لكبار السن وذوي الهمم والسيدات الحوامل.',
              'ما تعوقش غلق أبواب القطار، واستنى الركاب ينزلوا الأول قبل ما تركب.',
              'ممنوع التدخين والأكل داخل المحطات والعربات.',
              'ممنوع عبور شريط السكة، والعبث بمعدات وأجهزة المحطات والقطارات.',
              'ممنوع البيع والتسول ولصق الإعلانات داخل المحطات والقطارات بدون تصريح.',
              'حافظ على نظافة المحطة والعربة، وارمي المخلفات في الأماكن المخصصة.',
            ]),
            const SizedBox(height: 22),
            _sectionTitle(Icons.gavel_rounded, 'غرامات المترو'),
            _fineGroup(context, 'غرامة 50 جنيه', Colors.orange.shade700, const [
              'تجاوز عدد المحطات المحددة بالتذكرة',
              'استخدام نفس التذكرة في الذهاب والعودة',
              'الانتظار داخل المحطات أكثر من ساعتين',
              'تجاوز المنطقة المحددة للاشتراك',
              'تناول الأغذية داخل المرفق',
            ]),
            _fineGroup(context, 'غرامة 100 جنيه', Colors.deepOrange.shade700, const [
              'السفر بدون تذكرة',
              'عبور بوابات التذاكر الإلكترونية دون تذكرة',
              'استخدام تذكرة مخفضة دون وجه حق',
              'استخدام تذكرة في الخروج دون تسجيل دخول',
            ]),
            _fineGroup(context, 'غرامة 250 جنيه', Colors.red.shade700, const [
              'التدخين داخل عربات المترو والمحطات',
              'البيع بالمحطات والقطارات بدون تصريح',
              'التسول بالمحطات والقطارات',
              'لصق إعلانات أو ملصقات بدون تصريح',
              'عبور شريط سكة المترو',
              'إساءة استعمال أو العبث بأدوات ومعدات وأجهزة المحطات والقطارات',
              'استخدام أي آلات أو معدات في غير المخصص لها',
              'إعاقة غلق أبواب القطارات',
              'إلقاء المخلفات داخل المحطات والقطارات',
              'ركوب الرجال عربة السيدات في غير الأوقات المخصصة',
            ]),
            _fineGroup(context, 'غرامات الاشتراكات', Colors.purple.shade700, const [
              'استخدام اشتراك منتهي المدة: 300 جنيه عن كل شهر + 50 جنيه',
              'استخدام اشتراك منتهي الصلاحية فئة المحاربين القدماء: 200 جنيه عن كل شهر + 50 جنيه',
              'استخدام اشتراك كبار السن فوق 70 سنة لغير صاحبه: 1000 جنيه + 50 جنيه، مع سحب الاشتراك وإيقافه',
            ]),
            _fineGroup(context, 'غرامة تأخير القطارات', Colors.black87, const [
              'تأخير القطار نتيجة مخالفة أحد الركاب: 300 جنيه للدقيقة الواحدة',
              'تأخير القطار نتيجة مخالفة أحد الشركات: 600 جنيه للدقيقة الواحدة بالإضافة إلى قيمة الأضرار',
            ]),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Text(
                'المصدر: لائحة غرامات الهيئة القومية للأنفاق والشركة المصرية '
                'لإدارة وتشغيل المترو على الخطوط الثلاثة، وآخر مراجعة '
                'للقيم دي في ديسمبر 2026. القيم ممكن تتغير، واللوحات '
                'الإرشادية داخل المحطات هي المرجع النهائي.',
                style: TextStyle(fontSize: 13, height: 1.6, color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () async {
                final uri = Uri.parse(_sourceUrl);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  Get.snackbar(
                    'خطأ',
                    'تعذر فتح صفحة المصدر',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              },
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: const Text('صفحة الغرامات على موقع مترو القاهرة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE53935), size: 24),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, List<String> items) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: Color(0xFF43A047), size: 19),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      items[i],
                      style: const TextStyle(fontSize: 14.5, height: 1.55),
                    ),
                  ),
                ],
              ),
            ),
            if (i != items.length - 1)
              Divider(height: 1, color: Theme.of(context).dividerColor),
          ],
        ],
      ),
    );
  }

  Widget _fineGroup(BuildContext context, String title, Color color, List<String> items) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(height: 10),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(fontSize: 14.5, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
