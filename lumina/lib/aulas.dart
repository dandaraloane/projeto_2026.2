import 'package:flutter/material.dart';
import 'agenda.dart';
import 'inicio.dart';
import 'main.dart'; // Importa AppColors e LuminaStarPainter
import 'perfil.dart';
import 'tarefas.dart';

class AulaItem {
  final String disciplina;
  final String professor;
  final String horario;
  final String sala;
  final Color corDestaque;

  const AulaItem({
    required this.disciplina,
    required this.professor,
    required this.horario,
    required this.sala,
    required this.corDestaque,
  });
}

class AulasScreen extends StatefulWidget {
  final String userName;

  const AulasScreen({
    super.key,
    this.userName = 'Maria Júlia', // Gera iniciais 'MJ' como na imagem
  });

  @override
  State<AulasScreen> createState() => _AulasScreenState();
}

class _AulasScreenState extends State<AulasScreen> {
  // Índice 5 corresponde a 'SÁB 28' (selecionado na imagem)
  int _selectedDayIndex = 5;
  // Índice 1 corresponde à aba 'Aulas' na barra inferior
  final int _selectedNavIndex = 1;

  final _weekDays = [
    {'label': 'SEG', 'day': '30', 'fullName': 'Segunda-feira'},
    {'label': 'TER', 'day': '01', 'fullName': 'Terça-feira'},
    {'label': 'QUA', 'day': '02', 'fullName': 'Quarta-feira'},
    {'label': 'QUI', 'day': '03', 'fullName': 'Quinta-feira'},
    {'label': 'SEX', 'day': '04', 'fullName': 'Sexta-feira'},
    {'label': 'SÁB', 'day': '05', 'fullName': 'Sábado'},
  ];

  // Dados simulados por índice do dia (Sábado fica vazio)
  final Map<int, List<AulaItem>> _aulasPorDia = {
    0: [
      const AulaItem(
        disciplina: 'Engenharia de Software II',
        professor: 'Prof. Dr. Ricardo Mendes',
        horario: '08:00 - 09:40',
        sala: 'Bloco B · Sala 204',
        corDestaque: AppColors.purple,
      ),
      const AulaItem(
        disciplina: 'Banco de Dados Avançado',
        professor: 'Profa. Dra. Helena Costa',
        horario: '10:00 - 11:40',
        sala: 'Lab. Informática 03',
        corDestaque: AppColors.blue,
      ),
    ],
    2: [
      const AulaItem(
        disciplina: 'Interface Humano-Computador',
        professor: 'Profa. Camila Rocha',
        horario: '19:00 - 20:40',
        sala: 'Bloco A · Sala 102',
        corDestaque: AppColors.green,
      ),
    ],
    4: [
      const AulaItem(
        disciplina: 'Desenvolvimento Mobile',
        professor: 'Prof. Lucas Almeida',
        horario: '08:00 - 11:40',
        sala: 'Lab. Apple / Mobile',
        corDestaque: AppColors.orange,
      ),
    ],
  };

  String get _initials {
    final parts = widget.userName.trim().split(' ');
    if (parts.isEmpty || parts.first.isEmpty) return 'MJ';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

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

  @override
  Widget build(BuildContext context) {
    final currentDay = _weekDays[_selectedDayIndex];
    final aulasDoDia = _aulasPorDia[_selectedDayIndex] ?? [];

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 24),
                    _buildDaySelector(),
                    const SizedBox(height: 22),
                    _buildSummaryBanner(
                      count: aulasDoDia.length,
                      dayFullName: currentDay['fullName']!,
                    ),
                    const SizedBox(height: 20),
                    if (aulasDoDia.isEmpty)
                      _buildEmptyState()
                    else
                      _buildClassesList(aulasDoDia),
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
              const Text(
                'Aulas',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: 14),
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
              const SizedBox(width: 8),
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

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'GRADE SEMANAL',
          style: TextStyle(
            color: AppColors.purple,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            children: [
              TextSpan(
                text: 'Sua semana,\n',
                style: TextStyle(color: AppColors.ink),
              ),
              TextSpan(
                text: 'bem planejada.',
                style: TextStyle(color: AppColors.purple),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Consulte horários e encontre suas salas com facilidade.',
          style: TextStyle(
            fontSize: 13.5,
            color: AppColors.muted,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  Widget _buildDaySelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(_weekDays.length, (index) {
        final item = _weekDays[index];
        final isSelected = index == _selectedDayIndex;

        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedDayIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(
                left: index == 0 ? 0 : 4,
                right: index == _weekDays.length - 1 ? 0 : 4,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.purple : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item['label']!,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: isSelected
                          ? AppColors.paper.withOpacity(0.85)
                          : AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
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
    );
  }

  Widget _buildSummaryBanner({
    required int count,
    required String dayFullName,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.purpleSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              '$count',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: AppColors.purple,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                count == 1 ? 'aula programada' : 'aulas programadas',
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                dayFullName,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return CustomPaint(
      painter: _DashedBorderPainter(
        color: AppColors.line,
        borderRadius: 24,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 42, horizontal: 24),
        decoration: BoxDecoration(
          color: AppColors.paper.withOpacity(0.65),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: AppColors.purpleSoft,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.calendar_today_outlined,
                color: AppColors.purple,
                size: 22,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Dia livre',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Não existem aulas programadas para este dia',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassesList(List<AulaItem> aulas) {
    return Column(
      children: aulas.map((aula) {
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.paper,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 56,
                decoration: BoxDecoration(
                  color: aula.corDestaque,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      aula.horario,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: aula.corDestaque,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      aula.disciplina,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${aula.sala} · ${aula.professor}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'activeIcon': Icons.home_rounded, 'label': 'Início'},
      {'icon': Icons.article_outlined, 'activeIcon': Icons.article_rounded, 'label': 'Aulas'},
      {'icon': Icons.check_rounded, 'activeIcon': Icons.check_rounded, 'label': 'Tarefas'},
      {'icon': Icons.calendar_today_outlined, 'activeIcon': Icons.calendar_today_rounded, 'label': 'Agenda'},
      {'icon': Icons.person_outline_rounded, 'activeIcon': Icons.person_rounded, 'label': 'Perfil'},
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.paper,
        border: Border(
          top: BorderSide(color: AppColors.line, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = index == _selectedNavIndex;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (index == 0) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => InicioScreen(userName: widget.userName),
                        ),
                      );
                    } else if (index == 1) {
                      // Já está em Aulas
                    } else if (index == 2) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TarefasScreen(userName: widget.userName),
                        ),
                      );
                    } else if (index == 3) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AgendaScreen(userName: widget.userName),
                        ),
                      );
                    } else if (index == 4) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PerfilScreen(userName: widget.userName),
                        ),
                      );
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.purpleSoft
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          (isSelected ? item['activeIcon'] : item['icon'])
                              as IconData,
                          size: 22,
                          color: isSelected ? AppColors.purple : AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['label'] as String,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected ? AppColors.purple : AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// Painter para a borda tracejada do card "Dia livre"
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double borderRadius;

  _DashedBorderPainter({
    required this.color,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final path = Path()..addRRect(rrect);
    const dashWidth = 6.0;
    const dashSpace = 4.0;

    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final extractPath = metric.extractPath(
          distance,
          (distance + dashWidth).clamp(0.0, metric.length),
        );
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}