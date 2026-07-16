import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class AIWorkflowScreen extends StatefulWidget {
  const AIWorkflowScreen({super.key});

  @override
  State<AIWorkflowScreen> createState() => _AIWorkflowScreenState();
}

class _AIWorkflowScreenState extends State<AIWorkflowScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _isAr(BuildContext context) => context.locale.languageCode == 'ar';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ai_workflow'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(text: 'workflow_task_mapping'.tr()),
            Tab(text: 'workflow_context_plan'.tr()),
            Tab(text: 'workflow_coding_flow'.tr()),
            Tab(text: 'workflow_debugging'.tr()),
            Tab(text: 'workflow_staying_current'.tr()),
            Tab(text: 'workflow_summary'.tr()),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTaskMapping(context, theme),
          _buildContextPlan(context, theme),
          _buildCodingWorkflow(context, theme),
          _buildDebugging(context, theme),
          _buildStayingCurrent(context, theme),
          _buildSummary(context, theme),
        ],
      ),
    );
  }

  // 1. AI Task Mapping
  Widget _buildTaskMapping(BuildContext context, ThemeData theme) {
    final ar = _isAr(context);
    final tasks = [
      _TaskMapRow(
        task: ar ? "تسجيل الدخول" : "Login",
        usage: "Use AI",
        reason: ar
            ? "كود مصادقة وتدقيق قياسي ونموذجي؛ كتابته سريعة ومضمونة جداً بواسطة الذكاء الاصطناعي."
            : "Standard boilerplate authentication forms and validators. Highly accurate for AI generation.",
      ),
      _TaskMapRow(
        task: ar ? "إنشاء حساب" : "Register",
        usage: "Use AI",
        reason: ar
            ? "حقول إدخال قياسية مع قواعد التحقق. من السهل توليدها واختبارها مباشرة."
            : "Standard registration forms and fields. Easily generated and verified by AI.",
      ),
      _TaskMapRow(
        task: ar ? "إنشاء تذكرة" : "Create Ticket",
        usage: "Partial AI",
        reason: ar
            ? "الذكاء الاصطناعي يبني واجهة المستخدم وحقول البيانات، ويراجع المطور منطق الإرسال وتكامل النماذج."
            : "AI generates the form UI and model structure, while human reviews state updating and submission path.",
      ),
      _TaskMapRow(
        task: ar ? "تحديث التذكرة" : "Update Ticket",
        usage: "Partial AI",
        reason: ar
            ? "الذكاء الاصطناعي يقترح حقول التحديث، والمسؤول البشري يتحقق من صلاحيات التعديل وانتقالات الحالات."
            : "AI proposes state transitions, while human verifies permission controls and state constraints.",
      ),
      _TaskMapRow(
        task: ar ? "البحث في التذاكر" : "Search Ticket",
        usage: "Use AI",
        reason: ar
            ? "عمليات التصفية والبحث في القوائم المحلية هي خوارزميات قياسية يمكن للذكاء الاصطناعي كتابتها بدقة."
            : "Local list filtering algorithms. Basic code logic easily generated and tested by AI.",
      ),
      _TaskMapRow(
        task: ar ? "مراجعة الكود" : "Code Review",
        usage: "Human Only",
        reason: ar
            ? "تتطلب فهماً عميقاً لمعايير التصميم وأمن النظام والأهداف طويلة المدى للمشروع."
            : "Requires structural alignment, architecture consistency, and security context that AI lacks.",
      ),
      _TaskMapRow(
        task: ar ? "اختبارات الوحدة" : "Unit Testing",
        usage: "Partial AI",
        reason: ar
            ? "يولد الذكاء الاصطناعي هيكل الاختبار، بينما يحدد المطور الحالات الحدية الحرجة ومسارات التكامل الفعلي."
            : "AI scaffolds assertions and mocks, while humans design critical edge-cases and path coverage.",
      ),
      _TaskMapRow(
        task: ar ? "التوثيق" : "Documentation",
        usage: "Use AI",
        reason: ar
            ? "الذكاء الاصطناعي ممتاز في كتابة الشروحات والتعليقات التقنية والملفات التوضيحية بناءً على هيكل الكود."
            : "Excellent for formatting code comments, generating README summaries, and creating API docs.",
      ),
      _TaskMapRow(
        task: ar ? "تصحيح الأخطاء" : "Debugging",
        usage: "Partial AI",
        reason: ar
            ? "المطور يبحث في بيئة التشغيل وسجلات الأحداث، والذكاء الاصطناعي يساعد في صياغة الحلول المقترحة."
            : "Human must inspect logs and trace state first, then consult AI to suggest potential fixes.",
      ),
      _TaskMapRow(
        task: ar ? "القرارات المعمارية" : "Architecture Decisions",
        usage: "Human Only",
        reason: ar
            ? "تحديد طبقات التطبيق وإدارة الحالة واختيار الأطر البرمجية يتطلب خبرة بشرية وتقييم للمستقبل."
            : "Deciding architecture boundaries and framework selections requires expert human vision.",
      ),
      _TaskMapRow(
        task: ar ? "تخطيط الـ Sprint" : "Sprint Planning",
        usage: "Human Only",
        reason: ar
            ? "توزيع المهام، وتقدير فترات الإنجاز، والتنسيق بين أعضاء الفريق يحتاج إلى تقدير وعلاقات بشرية."
            : "Estimating efforts and resource assignments relies on empathy, team size, and business needs.",
      ),
      _TaskMapRow(
        task: ar ? "الموافقة على الإصدار" : "Release Approval",
        usage: "Human Only",
        reason: ar
            ? "تحمل المسؤولية القانونية والتشغيلية والتأكد من مطابقة شروط النشر تتطلب قراراً بشرياً واعياً."
            : "Requires legal compliance, human accountability, and business sign-off before production deployment.",
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? "مخطط مهام التطوير واستخدام الذكاء الاصطناعي" : "Engineering Tasks & AI Usage Matrix",
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            ar
                ? "يوضح هذا الجدول كيفية تقسيم المهام بين المهندس البشري والذكاء الاصطناعي لتحقيق أعلى جودة."
                : "This table defines division of work between the engineer and AI for optimal quality.",
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Card(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [
                      DataColumn(label: Text(ar ? "المهمة الهندسية" : "Engineering Task")),
                      DataColumn(label: Text(ar ? "استخدام الذكاء الاصطناعي" : "AI Usage")),
                      DataColumn(label: Text(ar ? "السبب والتفسير" : "Reason")),
                    ],
                    rows: tasks.map((t) {
                      Color badgeColor;
                      switch (t.usage) {
                        case 'Use AI':
                          badgeColor = Colors.green;
                          break;
                        case 'Partial AI':
                          badgeColor = Colors.orange;
                          break;
                        default:
                          badgeColor = Colors.red;
                      }

                      return DataRow(
                        cells: [
                          DataCell(Text(t.task, style: const TextStyle(fontWeight: FontWeight.w600))),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: badgeColor.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: badgeColor.withOpacity(0.5)),
                              ),
                              child: Text(
                                ar
                                    ? (t.usage == 'Use AI'
                                        ? 'ذكاء اصطناعي بالكامل'
                                        : t.usage == 'Partial AI'
                                            ? 'جزئي'
                                            : 'بشري فقط')
                                    : t.usage,
                                style: TextStyle(
                                  color: badgeColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            SizedBox(
                              width: 380,
                              child: Text(
                                t.reason,
                                softWrap: true,
                                style: const TextStyle(fontSize: 12.5),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 2. Context & Access Plan
  Widget _buildContextPlan(BuildContext context, ThemeData theme) {
    final ar = _isAr(context);
    
    final cards = [
      _ContextCardData(
        title: ar ? "المطالبة فقط" : "Prompt Only",
        icon: Icons.chat_bubble_outline_rounded,
        when: ar ? "الأسئلة العامة أو الاستعلام عن طريقة كتابة دالة محددة." : "General APIs syntax or algorithm formulas.",
        why: ar ? "سريعة وتكفي لحل المشكلات النظرية البسيطة دون تزويد كود المشروع." : "Quick answers without cluttering LLM memory.",
        unnecessary: ar ? "لا يوجد علاقة مباشرة ببنية الملفات الحالية وتجنب تبديد مدخلات الذكاء الاصطناعي." : "Project files are irrelevant to generic questions.",
      ),
      _ContextCardData(
        title: ar ? "ملف واحد" : "Single File",
        icon: Icons.description_outlined,
        when: ar ? "إعادة هيكلة واجهة مستخدم لـ Widget نقي أو إصلاح أخطاء الصياغة." : "Refactoring a localized widget or a helper class.",
        why: ar ? "الذكاء الاصطناعي يركز على الملف المعزول ويفهم التغييرات بدقة متناهية." : "Focuses AI attention solely on the isolated context.",
        unnecessary: ar ? "ملفات النظام الأخرى لا تؤثر على الكود المعزول وتشتت التركيز." : "Other modules have zero impact on this single file.",
      ),
      _ContextCardData(
        title: ar ? "ملفات متعددة" : "Multiple Files",
        icon: Icons.folder_copy_outlined,
        when: ar ? "إنشاء ViewModel يعتمد على نماذج البيانات والمستودعات." : "Creating a VM that relies on models and data sources.",
        why: ar ? "يساعد الذكاء الاصطناعي على فهم العلاقات البرمجية وتوليد كود متوافق." : "Enables AI to connect data layers with view models.",
        unnecessary: ar ? "الملفات الخارجية (كالإعدادات أو ملفات التوجيه) لا علاقة لها بالـ VM المعني." : "Unrelated screens do not need to be parsed.",
      ),
      _ContextCardData(
        title: ar ? "وحدة برمجية كاملة" : "Module",
        icon: Icons.view_module_outlined,
        when: ar ? "بناء ميزة جديدة بالكامل (مثال: ميزة المصادقة أو التذاكر)." : "Wiring a newly introduced module feature.",
        why: ar ? "تنسيق طبقات النماذج والواجهات والمزودات الخاصة بالكتلة البرمجية." : "Ensures structural dependencies within the feature are consistent.",
        unnecessary: ar ? "الميزات الأخرى تعمل بشكل مستقل ولا تؤثر على البنية الداخلية لهذه الوحدة." : "Other feature directories do not affect this scope.",
      ),
      _ContextCardData(
        title: ar ? "المستودع البرمجي كاملاً" : "Repository",
        icon: Icons.folder_zip_outlined,
        when: ar ? "إعادة هيكلة معمارية النظام بأكمله أو تتبع أخطاء معقدة في التوجيه والنظام." : "System-wide refactoring or routing conflicts.",
        why: ar ? "الذكاء الاصطناعي يحصل على صورة شاملة للمجلدات وملف pubspec والإعدادات العامة." : "AI gains visual structure of folders, routes, and configs.",
        unnecessary: ar ? "لمعظم مهام البرمجة اليومية والميزات المعزولة، يعتبر تزويد المشروع كاملاً إسرافاً للسياق ويسبب تشتت الموديل." : "For daily tasks, massive context risks context dilution and hallucinations.",
      ),
      _ContextCardData(
        title: ar ? "سجلات الأحداث" : "Logs",
        icon: Icons.terminal_outlined,
        when: ar ? "تحليل أخطاء وقت التشغيل واستثناءات تعطل التطبيق." : "Analyzing runtime bugs and crash states.",
        why: ar ? "سجل التتبع يحدد مكان وتاريخ المشكلة وقيم المتغيرات الحقيقية." : "Execution traces pinpoint exact crash variables.",
        unnecessary: ar ? "الكود المصدري وحده لا يظهر حالة البيانات المتغيرة أثناء تشغيل التطبيق." : "Raw code fails to show runtime memory and race states.",
      ),
      _ContextCardData(
        title: ar ? "الاختبارات" : "Tests",
        icon: Icons.fact_check_outlined,
        when: ar ? "التأكد من عدم حدوث تراجعات في جودة الكود والالتزام بالتطوير الموجه بالاختبار (TDD)." : "Ensuring code regressions are avoided.",
        why: ar ? "تحديد المواصفات المتوقعة للنظام بدقة وتوليد كود يطابق المتطلبات." : "Defines strictly expected behaviors for verification.",
        unnecessary: ar ? "كتابة منطق واجهة المستخدم لا تحتاج لسياق الاختبارات الكامل بل للنماذج والبيانات فقط." : "Visual layouts do not require testing mocks to render.",
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? "خطة مستويات السياق والوصول للذكاء الاصطناعي" : "AI Context & Access Strategy",
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            ar
                ? "تحديد الحجم المناسب للمعلومات الممررة للذكاء الاصطناعي يحمي كفاءة المعالجة ويمنع التشتت."
                : "Providing the correct level of context prevents AI confusion, saves token budget and yields higher precision.",
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossCount = constraints.maxWidth >= 900 ? 3 : (constraints.maxWidth >= 600 ? 2 : 1);
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossCount,
                    childAspectRatio: constraints.maxWidth >= 600 ? 1.3 : 1.1,
                    crossAxisSpacing: 12.0,
                    mainAxisSpacing: 12.0,
                  ),
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    final item = cards[index];
                    return Card(
                      color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.3),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(item.icon, color: theme.colorScheme.primary, size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  item.title,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const Divider(height: 16),
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildContextPoint(ar ? "متى تستخدم:" : "When to use:", item.when, theme),
                                    _buildContextPoint(ar ? "لماذا:" : "Why:", item.why, theme),
                                    _buildContextPoint(
                                        ar ? "لماذا نقيد الوصول:" : "Why limit access:", item.unnecessary, theme,
                                        isWarning: true),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContextPoint(String label, String value, ThemeData theme, {bool isWarning = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.bodySmall?.copyWith(height: 1.3),
          children: [
            TextSpan(
              text: "$label ",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isWarning ? theme.colorScheme.error : theme.colorScheme.primary,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(color: theme.colorScheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }

  // 3. AI Coding Workflow
  Widget _buildCodingWorkflow(BuildContext context, ThemeData theme) {
    final ar = _isAr(context);
    
    final steps = [
      _StepData(
        title: ar ? "تأطير المهمة" : "Task Framing",
        desc: ar
            ? "تقسيم ميزة 'إنشاء تذكرة' إلى أهداف واضحة: واجهة النموذج، حقول الإدخال، قواعد التحقق، وإدارة الحالة."
            : "Deconstruct the 'Create Ticket' feature into objectives: Input fields, validation, and state notifications.",
      ),
      _StepData(
        title: ar ? "كتابة المطالبة" : "Prompting",
        desc: ar
            ? "صياغة تعليمات دقيقة للذكاء الاصطناعي لكتابة واجهة نموذج الإدخال ومزود الحالة باستخدام Riverpod."
            : "Provide detailed guidelines for the ticket creation form layout and Riverpod state notifiers.",
      ),
      _StepData(
        title: ar ? "خطة الذكاء الاصطناعي" : "AI Plan",
        desc: ar
            ? "يقترح الموديل إنشاء نموذج TicketModel، ومستودع محلي، ومزود الحالة، وتصميم نموذج الإدخال."
            : "AI proposes building TicketModel, state notifiers, local store append, and input page UI.",
      ),
      _StepData(
        title: ar ? "مراجعة المهندس" : "Human Review",
        desc: ar
            ? "يقوم المهندس بمراجعة خطة الذكاء الاصطناعي للتأكد من اتباع معمارية الكود النظيف والمبادئ البرمجية SOLID."
            : "Human reviews the plan for Clean Architecture alignments, SOLID compliance, and RTL design constraints.",
      ),
      _StepData(
        title: ar ? "التنفيذ البرمجي" : "Implementation",
        desc: ar
            ? "يقوم الذكاء الاصطناعي بتوليد الأكواد المطلوبة، ويقوم المطور بدمجها وترتيب مسارات الملفات."
            : "AI generates files. Human places them in domain/data/presentation folders and links to routing.",
      ),
      _StepData(
        title: ar ? "فحص المخرجات" : "Output Inspection",
        desc: ar
            ? "التأكد من استخدام الألوان المعرفة في السمة العامة ThemeData وعدم وجود قيم نصوص ثابتة بدون ترجمة."
            : "Human inspects generated code ensuring no hardcoded colors are used and localization .tr() is active.",
      ),
      _StepData(
        title: ar ? "التحقق والاختبار" : "Verification",
        desc: ar
            ? "تشغيل التطبيق محلياً واختبار النماذج على أحجام شاشات مختلفة والتأكد من مطابقة اللغة العربية للتوجيه RTL."
            : "Run local builds. Verify responsive layouts (mobile & desktop), form validations, and RTL direction shifts.",
      ),
      _StepData(
        title: ar ? "القرار النهائي" : "Final Decision",
        desc: ar
            ? "دمج الميزة بنجاح في الفرع الرئيسي بعد اجتياز الفحوصات والتحقق البشري من كفاءتها."
            : "Approve and merge code to main branch, or reject and iterate if layout anomalies are detected.",
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? "مسار البرمجة بمساعدة الذكاء الاصطناعي لميزة (إنشاء تذكرة)" : "AI Coding Workflow (Create Ticket Feature)",
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            ar
                ? "خطوات توضح كيفية إشراك الذكاء الاصطناعي مع إبقاء التحكم والقرارات الأساسية بيد المهندس."
                : "This structured workflow details how AI is leveraged during implementation while maintaining human ownership.",
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: Stepper(
                  physics: const ClampingScrollPhysics(),
                  currentStep: 0,
                  controlsBuilder: (context, details) => const SizedBox.shrink(),
                  steps: steps.map((s) {
                    final index = steps.indexOf(s);
                    return Step(
                      title: Text(
                        "${index + 1}. ${s.title}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      content: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4.0, bottom: 8.0),
                          child: Text(
                            s.desc,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(0.8),
                            ),
                          ),
                        ),
                      ),
                      isActive: true,
                      state: StepState.indexed,
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 4. Debugging & Verification
  Widget _buildDebugging(BuildContext context, ThemeData theme) {
    final ar = _isAr(context);
    
    final timeline = [
      _TimelineItemData(
        title: ar ? "1. فحص سجلات الأحداث" : "1. Inspect Logs",
        desc: ar
            ? "فحص سجل الأحداث عند الضغط على 'إرسال التذكرة'. يظهر السجل أن التذكرة أضيفت بنجاح إلى المستودع المحلي الذاكرة."
            : "Review console print statements on ticket submission. Confirm ticket is correctly saved in the memory repository.",
        icon: Icons.search,
      ),
      _TimelineItemData(
        title: ar ? "2. قراءة تتبع الأخطاء" : "2. Read Stack Trace",
        desc: ar
            ? "لا توجد أي استثناءات أو أخطاء تعطل في وحدة التحكم؛ مما يعني أن منطق الإضافة برمجيًا يعمل بشكل سليم."
            : "Confirm console shows zero stack trace errors or exceptions, pointing to a state update/UI issue rather than a crash.",
        icon: Icons.code,
      ),
      _TimelineItemData(
        title: ar ? "3. مراجعة الملفات المعدلة" : "3. Review Changed Files",
        desc: ar
            ? "مراجعة كود واجهة 'تذاكري' ومزود Riverpod. ملاحظة أن واجهة 'تذاكري' تراقب مزودًا يفحص رقم الموظف الحالي، ولكن لم يتم تحديث/إعادة تحميل المزود عند إضافة تذكرة جديدة."
            : "Inspect MyTickets view and Riverpod notifier. Notice that the view watches a list filtered by userId, but the list notifier is not notifying listeners of the updates.",
        icon: Icons.article_outlined,
      ),
      _TimelineItemData(
        title: ar ? "4. سؤال الذكاء الاصطناعي بعد التحليل" : "4. Ask AI Only After Investigation",
        desc: ar
            ? "سؤال الذكاء الاصطناعي بشكل دقيق: 'لماذا لا تقوم واجهة مستخدم Riverpod بتحديث قائمتها عندما يتم استدعاء إضافة تذكرة في المستودع المحلي؟'"
            : "Consult AI with exact details: 'Why does our StateNotifier list filter not trigger UI rebuilds when a new ticket is added?'",
        icon: Icons.psychology,
      ),
      _TimelineItemData(
        title: ar ? "5. مراجعة اقتراح الذكاء الاصطناعي" : "5. Review AI Suggestion",
        desc: ar
            ? "اقترح الذكاء الاصطناعي تعديل حالة Notifier لتصبح نسخة جديدة كاملة من القائمة (إعادة تعيين القائمة بالكامل لتشغيل التنبيهات) بدلاً من تعديل القائمة الحالية مباشرة."
            : "AI proposes updating the notifier state to a newly emitted list instance (triggering observers) rather than mutating the array.",
        icon: Icons.lightbulb_outline,
      ),
      _TimelineItemData(
        title: ar ? "6. تشغيل الاختبارات" : "6. Run Tests",
        desc: ar
            ? "كتابة اختبار وحدة يحاكي إضافة تذكرة والتأكد من تغير قائمة المزود المنبعثة واجتياز الاختبار بنجاح."
            : "Execute unit tests simulating ticket addition to ensure the state notifier changes values reactively.",
        icon: Icons.check_circle_outline,
      ),
      _TimelineItemData(
        title: ar ? "7. القرار النهائي" : "7. Final Decision",
        desc: ar
            ? "اتخاذ قرار 'حفظ وتثبيت التعديل' (Keep) وتضمين الحل البرمجي في الكود لأن الاختبارات والواجهة تعمل الآن بنجاح."
            : "Make the final choice: 'Keep' the solution. Fix is pushed to staging since UI updates instantly and tests pass.",
        icon: Icons.gavel_outlined,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? "تصحيح الأخطاء والتحقق (تأخر ظهور التذكرة الجديدة)" : "Debugging Timeline (Tickets Not Displayed Bug)",
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            ar
                ? "يوضح هذا المخطط أسلوب التحقيق الاستكشافي قبل اللجوء للذكاء الاصطناعي وإقرار الحلول."
                : "This pipeline illustrates structural investigation before querying AI for fixes.",
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: timeline.length,
              itemBuilder: (context, index) {
                final item = timeline[index];
                final isLast = index == timeline.length - 1;

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Timeline nodes and lines
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: index == timeline.length - 1
                                ? Colors.green.withOpacity(0.2)
                                : theme.colorScheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            item.icon,
                            size: 18,
                            color: index == timeline.length - 1 ? Colors.green : theme.colorScheme.primary,
                          ),
                        ),
                        if (!isLast)
                          Container(
                            width: 2,
                            height: 60,
                            color: theme.colorScheme.outlineVariant,
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    
                    // Card contents
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Card(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.desc,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurface.withOpacity(0.8),
                                    height: 1.3,
                                  ),
                                ),
                                if (isLast) ...[
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8.0,
                                    children: [
                                      _buildDecisionBadge(ar ? "تثبيت الحل" : "Keep", Colors.green),
                                      _buildDecisionBadge(ar ? "مراجعة" : "Revise", Colors.amber),
                                      _buildDecisionBadge(ar ? "رفض" : "Reject", Colors.red),
                                      _buildDecisionBadge(ar ? "تراجع" : "Roll Back", Colors.grey),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDecisionBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }

  // 5. Staying Current
  Widget _buildStayingCurrent(BuildContext context, ThemeData theme) {
    final ar = _isAr(context);
    
    final resources = [
      _DocResource(
        name: "Flutter Documentation",
        url: "https://docs.flutter.dev",
        desc: ar ? "الموقع الرسمي لتوثيق فلاتر وأدلة التطوير." : "Official API reference and developer guides for Flutter.",
      ),
      _DocResource(
        name: "Dart Language Guide",
        url: "https://dart.dev/guides",
        desc: ar ? "شروحات لغة دارت ومعايير الأداء والأنماط." : "Dart language features, libraries and performance guidelines.",
      ),
      _DocResource(
        name: "Riverpod State Management",
        url: "https://riverpod.dev",
        desc: ar ? "دليل إدارة الحالة والتحكم بالبيانات تفاعليًا." : "Official documentation for Riverpod state architecture.",
      ),
      _DocResource(
        name: "GoRouter Navigation Guide",
        url: "https://pub.dev/packages/go_router",
        desc: ar ? "توثيق التوجيه المعقد وتمرير البيانات البرمجية." : "Declarative routing package docs for Flutter apps.",
      ),
      _DocResource(
        name: "Material Design M3 Specs",
        url: "https://m3.material.io",
        desc: ar ? "دليل التصميم الحديث وتوزيع الألوان والسمات." : "Specs, styling design guidelines and components for Material 3.",
      ),
      _DocResource(
        name: "OpenAI Developer Platform",
        url: "https://platform.openai.com/docs",
        desc: ar ? "توثيق واجهات برمجة تطبيقات GPT ومحددات المعالجة." : "API developer references for GPT modeling and constraints.",
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? "التوثيق الرسمي ومراجعة المعلومات" : "Official Resources & Documentation",
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            ar
                ? "يجب دائمًا التحقق من إجابات الذكاء الاصطناعي عبر مراجعة الوثائق البرمجية الرسمية."
                : "Always cross-reference AI answers with official developer documentations.",
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: resources.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Callout warning box
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.colorScheme.error.withOpacity(0.3)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.warning_amber_rounded, color: theme.colorScheme.error, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ar ? "لماذا يجب التحقق من إجابات الذكاء الاصطناعي؟" : "Why verify AI output?",
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: theme.colorScheme.error,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ar
                                    ? "نماذج الذكاء الاصطناعي قد تعاني من 'الهلوسة البرمجية' أو تقترح دوال مهجورة (Deprecated) وتفتقد للتحديثات البرمجية الصادرة مؤخرًا لحزم Flutter و Riverpod."
                                    : "LLM models suffer from 'hallucinations', suggest deprecated APIs, and do not possess realtime updates of newly released libraries and Flutter SDK revisions.",
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final res = resources[index - 1];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.menu_book, color: theme.colorScheme.primary),
                    title: Text(res.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(res.desc),
                        const SizedBox(height: 4),
                        Text(
                          res.url,
                          style: TextStyle(
                            color: theme.colorScheme.secondary,
                            fontSize: 11,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 6. Assignment Summary
  Widget _buildSummary(BuildContext context, ThemeData theme) {
    final ar = _isAr(context);
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? "ملخص مسار هندسة الذكاء الاصطناعي" : "AI Engineering Workflow Summary",
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView(
              children: [
                _buildSummarySection(
                  title: ar ? "أين يساعد الذكاء الاصطناعي؟" : "Where AI Helps",
                  icon: Icons.offline_bolt_outlined,
                  color: Colors.green,
                  points: ar
                      ? [
                          "توليد النماذج البرمجية والأكواد الهيكلية المكررة بسرعة.",
                          "اقتراح كتابة اختبارات الوحدة القياسية لتغطية الكود.",
                          "المساعدة في صياغة الأفكار البرمجية وتنسيق تعليقات التوثيق."
                        ]
                      : [
                          "Generating standard boilerplate models and repositories efficiently.",
                          "Scaffolding unit testing formats and boundary mock cases.",
                          "Structuring inline code comments and markdown file drafts."
                        ],
                  theme: theme,
                ),
                _buildSummarySection(
                  title: ar ? "أين تتطلب المراجعة البشرية؟" : "Where Human Review is Required",
                  icon: Icons.remove_red_eye_outlined,
                  color: Colors.orange,
                  points: ar
                      ? [
                          "مراجعة بنية الملفات وترابط الطبقات لضمان اتباع الكود النظيف.",
                          "التحقق من صحة الألوان والسمات مع المظهر الموحد للتطبيق.",
                          "إقرار انتقالات الحالة المعقدة والتحكم بصلاحيات المستخدمين."
                        ]
                      : [
                          "Enforcing design architecture integrity and clean class boundaries.",
                          "Auditing Theme styling compliance (no hardcoded visual constants).",
                          "Confirming core state mutations and authorization parameters."
                        ],
                  theme: theme,
                ),
                _buildSummarySection(
                  title: ar ? "التحقق المبني على الأدلة والتخطيط" : "Evidence-Based Verification & Planning",
                  icon: Icons.checklist_rtl_outlined,
                  color: Colors.blue,
                  points: ar
                      ? [
                          "التخطيط المسبق وصياغة متطلبات الميزة يمنعان توليد كود ذو جودة رديئة.",
                          "التحقق المستمر بتشغيل الكود وإجراء اختبارات السلامة قبل دمج التغييرات.",
                          "التحقيق الذاتي وفحص سجلات التشغيل أولاً قبل اللجوء للذكاء الاصطناعي للحصول على حل للمشكلة."
                        ]
                      : [
                          "Defining clear requirements upfront avoids wasting context budget.",
                          "Executing validation suites (tests and visual checks) to prove execution correctness.",
                          "Analyzing crash reports and application state prior to soliciting LLM answers."
                        ],
                  theme: theme,
                ),
                _buildSummarySection(
                  title: ar ? "الحكم الهندسي البشري" : "Human Engineering Judgment",
                  icon: Icons.shield_outlined,
                  color: theme.colorScheme.primary,
                  points: ar
                      ? [
                          "المهندس البشري هو المسؤول الأول والوحيد عن الكود المنتج والقرارات التشغيلية.",
                          "الذكاء الاصطناعي أداة مساعدة لرفع الكفاءة وليس بديلاً لالتزام المهندس بسلامة التطبيق."
                        ]
                      : [
                          "The human developer remains fully accountable for software security and execution.",
                          "AI is a powerful co-pilot to multiply output, not a replacement for engineering responsibility."
                        ],
                  theme: theme,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection({
    required String title,
    required IconData icon,
    required Color color,
    required List<String> points,
    required ThemeData theme,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...points.map((p) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0, left: 4.0, right: 8.0),
                        child: CircleAvatar(radius: 3, backgroundColor: theme.colorScheme.onSurface),
                      ),
                      Expanded(
                        child: Text(
                          p,
                          style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

// Data structures
class _TaskMapRow {
  final String task;
  final String usage;
  final String reason;

  _TaskMapRow({required this.task, required this.usage, required this.reason});
}

class _ContextCardData {
  final String title;
  final IconData icon;
  final String when;
  final String why;
  final String unnecessary;

  _ContextCardData({
    required this.title,
    required this.icon,
    required this.when,
    required this.why,
    required this.unnecessary,
  });
}

class _StepData {
  final String title;
  final String desc;

  _StepData({required this.title, required this.desc});
}

class _TimelineItemData {
  final String title;
  final String desc;
  final IconData icon;

  _TimelineItemData({required this.title, required this.desc, required this.icon});
}

class _DocResource {
  final String name;
  final String url;
  final String desc;

  _DocResource({required this.name, required this.url, required this.desc});
}
