
import 'package:flutter/material.dart';
import 'main.dart';
import 'aulas.dart';
import 'tarefas.dart';
import 'agenda.dart';
import 'perfil.dart';

class LembreteItem {
  final String titulo;
  final String descricao;
  final String tipo;
  final String dataFormatada;
  final String horario;
  final String notificar;

  const LembreteItem({
    required this.titulo,
    required this.descricao,
    required this.tipo,
    required this.dataFormatada,
    required this.horario,
    required this.notificar,
  });
}

class InicioScreen extends StatefulWidget {
  final String userName;

  const InicioScreen({
    super.key,
    this.userName = 'Dandara',
  });

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  // Índice selecionado na semana (2 = QUA 02)
  int _selectedDayIndex = 2;
  int _selectedNavIndex = 0;

  final List<LembreteItem> _lembretesCriados = [];

  final _weekDays = [
    {'label': 'SEG', 'day': '30'},
    {'label': 'TER', 'day': '01'},
    {'label': 'QUA', 'day': '02'},
    {'label': 'QUI', 'day': '03'},
    {'label': 'SEX', 'day': '04'},
    {'label': 'SÁB', 'day': '05'},
  ];

  void _showFeedback(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.purple,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _abrirTelaAulas() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AulasScreen(userName: widget.userName),
      ),
    );
  }

  void _abrirTelaTarefas() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TarefasScreen(userName: widget.userName),
      ),
    );
  }

  void _abrirTelaAgenda() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AgendaScreen(userName: widget.userName),
      ),
    );
  }

  void _abrirTelaPerfil() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PerfilScreen(userName: widget.userName),
      ),
    );
  }

  Future<void> _abrirModalNovoLembrete() async {
    final novo = await showModalBottomSheet<LembreteItem>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _NovoLembreteSheet(),
    );

    if (novo != null && mounted) {
      setState(() {
        _lembretesCriados.insert(0, novo);
      });
      _showFeedback('Lembrete "${novo.titulo}" criado!');
    }
  }

  String get _initials {
    final parts = widget.userName.trim().split(' ');
    if (parts.isEmpty || parts.first.isEmpty) return 'DN';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final selectedDay = _weekDays[_selectedDayIndex]['day'];
    final hasClassToday = selectedDay == '02';

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            // Barra superior fixa
            _buildTopBar(),

            // Conteúdo rolável
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGreetingSection(),
                    const SizedBox(height: 22),
                    _buildFocusCard(hasClassToday: hasClassToday),
                    const SizedBox(height: 26),
                    _buildWeekSection(hasClassToday: hasClassToday),
                    const SizedBox(height: 26),
                    _buildRemindersSection(),
                    const SizedBox(height: 26),
                    _buildDeadlinesSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(
          bottom: BorderSide(color: AppColors.line, width: 0.8),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'lumina',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  color: AppColors.purple,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 5),
              CustomPaint(
                size: const Size(21, 21),
                painter: LuminaStarPainter(color: AppColors.purple),
              ),
            ],
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () => _showFeedback('Sem novas notificações'),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(
                        Icons.notifications_none_rounded,
                        color: AppColors.ink,
                        size: 24,
                      ),
                    ),
                    Positioned(
                      right: 7,
                      top: 7,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE5484D),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: AppColors.purpleSoft,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  _initials,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.purple,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGreetingSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'QUARTA · 02 DE DEZ.',
                style: TextStyle(
                  color: AppColors.purple,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
              const SizedBox(height: 6),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                  children: [
                    TextSpan(
                      text: 'Olá, ${widget.userName}.\n',
                      style: const TextStyle(color: AppColors.ink),
                    ),
                    const TextSpan(
                      text: 'Vamos iluminar o dia?',
                      style: TextStyle(color: AppColors.purple),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: _abrirModalNovoLembrete,
          child: Container(
            width: 74,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.purple, AppColors.purpleDark],
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: AppColors.purple.withOpacity(0.28),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_rounded, color: AppColors.paper, size: 22),
                SizedBox(height: 4),
                Text(
                  'Novo\nlembrete',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.paper,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFocusCard({required bool hasClassToday}) {
    final totalCompromissos = 5 + _lembretesCriados.length;
    final pendentesCount = 3 + _lembretesCriados.length;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF932BF2),
            Color(0xFF6A14C2),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -22,
            child: CustomPaint(
              size: const Size(150, 150),
              painter: LuminaStarPainter(
                color: AppColors.paper.withOpacity(0.10),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'SEU DIA EM FOCO',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFE7D4FC),
                            letterSpacing: 1.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$totalCompromissos compromissos',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.paper,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 68,
                      height: 68,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 68,
                            height: 68,
                            child: CircularProgressIndicator(
                              value: 0.25,
                              strokeWidth: 4.5,
                              backgroundColor: AppColors.paper.withOpacity(0.22),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.paper,
                              ),
                            ),
                          ),
                          const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '25%',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.paper,
                                  height: 1.1,
                                ),
                              ),
                              Text(
                                'concluído',
                                style: TextStyle(
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFE7D4FC),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: _buildFocusStat(
                        value: '$pendentesCount',
                        label: 'pendentes',
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 32,
                      color: AppColors.paper.withOpacity(0.22),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: _buildFocusStat(value: '1', label: 'concluídos'),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 32,
                      color: AppColors.paper.withOpacity(0.22),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: _buildFocusStat(
                          value: hasClassToday ? '1' : '0',
                          label: 'aulas hoje',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFocusStat({required String value, required String label}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.paper,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            color: Color(0xFFE7D4FC),
          ),
        ),
      ],
    );
  }

  Widget _buildWeekSection({required bool hasClassToday}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Aulas da semana',
              style: TextStyle(
                fontSize: 17.5,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
                letterSpacing: -0.3,
              ),
            ),
            GestureDetector(
              onTap: _abrirTelaAulas,
              child: const Row(
                children: [
                  Text(
                    'Ver grade',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.purple,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.purple,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_weekDays.length, (index) {
            final item = _weekDays[index];
            final isSelected = index == _selectedDayIndex;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedDayIndex = index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: EdgeInsets.only(
                    right: index == _weekDays.length - 1 ? 0 : 6,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.purple : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.purple.withOpacity(0.28),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Column(
                    children: [
                      Text(
                        item['label']!,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? AppColors.paper.withOpacity(0.9)
                              : AppColors.muted,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item['day']!,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: isSelected ? AppColors.paper : AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        if (hasClassToday) _buildClassCard() else _buildFreeDayCard(),
      ],
    );
  }

  Widget _buildClassCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line, width: 1.1),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.purpleSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: AppColors.purple,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aula de Roni 😬',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Quarta-feira · 19:00 – 22:00',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _buildFreeDayCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line, width: 1.1),
      ),
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.purpleSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calendar_today_outlined,
              color: AppColors.purple,
              size: 20,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Aula de Roni',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Apresentação dos Requisitos',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemindersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Próximos lembretes',
              style: TextStyle(
                fontSize: 17.5,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
                letterSpacing: -0.3,
              ),
            ),
            GestureDetector(
              onTap: _abrirTelaTarefas,
              child: const Row(
                children: [
                  Text(
                    'Ver todos',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.purple,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.purple,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ..._lembretesCriados.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildReminderTile(
              icon: Icons.notifications_active_outlined,
              iconColor: AppColors.purple,
              iconBg: AppColors.purpleSoft,
              title: item.titulo,
              subtitle: '${item.dataFormatada} · ${item.horario}',
            ),
          ),
        ),
        _buildReminderTile(
          icon: Icons.article_outlined,
          iconColor: AppColors.purple,
          iconBg: AppColors.purpleSoft,
          title: 'Residência',
          subtitle: '03 de dez. · 08:00',
        ),
        const SizedBox(height: 10),
        _buildReminderTile(
          icon: Icons.grid_view_rounded,
          iconColor: AppColors.orange,
          iconBg: const Color(0xFFFDF0E6),
          title: 'Relatório e banner de Cooperação',
          subtitle: '04 de dez. · 23:59',
        ),
        const SizedBox(height: 10),
        _buildReminderTile(
          icon: Icons.check_rounded,
          iconColor: AppColors.green,
          iconBg: const Color(0xFFE6F5F1),
          title: 'Agora é curtir',
          subtitle: '05 de dez. · 18:00',
        ),
      ],
    );
  }

  Widget _buildReminderTile({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line, width: 1.0),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: AppColors.orange,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildDeadlinesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Prazos importantes',
              style: TextStyle(
                fontSize: 17.5,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
                letterSpacing: -0.3,
              ),
            ),
            GestureDetector(
              onTap: () => _showFeedback('Ver todos os prazos'),
              child: const Row(
                children: [
                  Text(
                    'Ver prazos',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.purple,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.purple,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFDF3EA),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.orange.withOpacity(0.28),
              width: 1.1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '5',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.orange,
                        height: 1.1,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'DEZ',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.orange,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PRIORIDADE ALTA',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.orange,
                        letterSpacing: 1.0,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Rematrícula 2025.2',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Confirme seus dados e monte a grade do próximo sem...',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.ink,
                size: 20,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'Início'},
      {'icon': Icons.article_outlined, 'label': 'Aulas'},
      {'icon': Icons.check_rounded, 'label': 'Tarefas'},
      {'icon': Icons.calendar_today_outlined, 'label': 'Agenda'},
      {'icon': Icons.person_outline_rounded, 'label': 'Perfil'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.paper,
        border: Border(
          top: BorderSide(color: AppColors.line, width: 1.0),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isActive = index == _selectedNavIndex;
            final icon = items[index]['icon'] as IconData;
            final label = items[index]['label'] as String;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  if (index == 0) {
                    setState(() => _selectedNavIndex = 0);
                  } else if (index == 1) {
                    _abrirTelaAulas();
                  } else if (index == 2) {
                    _abrirTelaTarefas();
                  } else if (index == 3) {
                    _abrirTelaAgenda();
                  } else if (index == 4) {
                    _abrirTelaPerfil();
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.purpleSoft
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        size: 20,
                        color: isActive ? AppColors.purple : AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight:
                            isActive ? FontWeight.w700 : FontWeight.w500,
                        color: isActive ? AppColors.purple : AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NovoLembreteSheet extends StatefulWidget {
  const _NovoLembreteSheet();

  @override
  State<_NovoLembreteSheet> createState() => _NovoLembreteSheetState();
}

class _NovoLembreteSheetState extends State<_NovoLembreteSheet> {
  final _tituloController = TextEditingController();
  final _descricaoController = TextEditingController();
  String _tipo = 'Estudo';
  String _dataFormatada = '02 de dez.';
  String _horario = '18:00';
  String _notificar = '30 min antes';

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  void _salvar() {
    final titulo = _tituloController.text.trim();
    if (titulo.isEmpty) return;

    Navigator.pop(
      context,
      LembreteItem(
        titulo: titulo,
        descricao: _descricaoController.text.trim(),
        tipo: _tipo,
        dataFormatada: _dataFormatada,
        horario: _horario,
        notificar: _notificar,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        22,
        14,
        22,
        24 + MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const Text(
            'Novo lembrete',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _tituloController,
            decoration: InputDecoration(
              labelText: 'Título',
              filled: true,
              fillColor: AppColors.paper,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.line),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descricaoController,
            decoration: InputDecoration(
              labelText: 'Descrição (opcional)',
              filled: true,
              fillColor: AppColors.paper,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.line),
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _salvar,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.purple,
                foregroundColor: AppColors.paper,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Salvar lembrete',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
