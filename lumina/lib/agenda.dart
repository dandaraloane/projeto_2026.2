import 'package:flutter/material.dart';
import 'main.dart';
import 'inicio.dart';
import 'aulas.dart';
import 'tarefas.dart';
import 'perfil.dart';

enum AgendaViewMode { dia, semana, mes }

class AgendaEvento {
  final String id;
  final String categoria;
  final String titulo;
  final String descricao;
  final int dia;
  final String mesLabel;
  final String horario;
  final String antecedencia;
  final String status;
  bool concluido;

  AgendaEvento({
    required this.id,
    required this.categoria,
    required this.titulo,
    required this.descricao,
    required this.dia,
    required this.mesLabel,
    required this.horario,
    this.antecedencia = '30 min antes',
    this.status = 'Pendente',
    this.concluido = false,
  });
}

class AgendaScreen extends StatefulWidget {
  final String userName;

  const AgendaScreen({
    super.key,
    this.userName = 'Dandara',
  });

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  AgendaViewMode _viewMode = AgendaViewMode.semana;
  int _selectedDay = 2;
  int _mesSelecionado = 12;
  final int _anoSelecionado = 2026;

  final List<AgendaEvento> _eventos = [
    AgendaEvento(
      id: 'leitura-cap-6',
      categoria: 'ESTUDO',
      titulo: 'Leitura do capítulo 6',
      descricao: 'Fundamentos de banco de dados.',
      dia: 2,
      mesLabel: '02 de dezembro',
      horario: '18:00',
      antecedencia: '30 min antes',
      status: 'Pendente',
    ),
    AgendaEvento(
      id: 'aula-roni-02',
      categoria: 'AULA',
      titulo: 'Aula de Roni — Apresentação',
      descricao: 'Apresentação dos Requisitos e revisão do conteúdo.',
      dia: 2,
      mesLabel: '02 de dezembro',
      horario: '19:00',
      antecedencia: '15 min antes',
      status: 'Pendente',
    ),
    AgendaEvento(
      id: 'residencia-03',
      categoria: 'ACADÊMICO',
      titulo: 'Residência',
      descricao: 'Atividades e acompanhamento da residência.',
      dia: 3,
      mesLabel: '03 de dezembro',
      horario: '08:00',
      antecedencia: '30 min antes',
      status: 'Pendente',
    ),
    AgendaEvento(
      id: 'cooperacao-04',
      categoria: 'ENTREGA',
      titulo: 'Relatório e banner de Cooperação',
      descricao: 'Envio final do relatório e do banner.',
      dia: 4,
      mesLabel: '04 de dezembro',
      horario: '23:59',
      antecedencia: '1h antes',
      status: 'Pendente',
    ),
    AgendaEvento(
      id: 'curtir-05',
      categoria: 'PESSOAL',
      titulo: 'Agora é curtir',
      descricao: 'Descanso após as entregas da semana.',
      dia: 5,
      mesLabel: '05 de dezembro',
      horario: '18:00',
      antecedencia: '30 min antes',
      status: 'Pendente',
    ),
  ];

  // Semana centrada em 30/11 a 05/12 para alinhar com o inicio.dart
  final _semanaDezembro = [
    {'label': 'SEG.', 'day': 30, 'mes': 11},
    {'label': 'TER.', 'day': 1, 'mes': 12},
    {'label': 'QUA.', 'day': 2, 'mes': 12},
    {'label': 'QUI.', 'day': 3, 'mes': 12},
    {'label': 'SEX.', 'day': 4, 'mes': 12},
    {'label': 'SÁB.', 'day': 5, 'mes': 12},
  ];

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

  String get _nomeMesAtual {
    switch (_mesSelecionado) {
      case 11:
        return 'Novembro De $_anoSelecionado';
      case 12:
      default:
        return 'Dezembro De $_anoSelecionado';
    }
  }

  String _formatarCabecalhoData(int dia, int mes) {
    final diaStr = dia.toString().padLeft(2, '0');
    final mesNome = mes == 11 ? 'novembro' : 'dezembro';
    return '$diaStr de $mesNome';
  }

  List<AgendaEvento> get _eventosDoDiaSelecionado {
    return _eventos.where((e) => e.dia == _selectedDay).toList();
  }

  void _showFeedback(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.purple,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _abrirDetalhesEvento(AgendaEvento evento) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: EdgeInsets.fromLTRB(
            22,
            12,
            22,
            24 + MediaQuery.of(sheetContext).viewInsets.bottom,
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
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    evento.categoria,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AppColors.purple,
                      letterSpacing: 1.2,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(sheetContext),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                evento.titulo,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: evento.concluido
                          ? const Color(0xFFE6F5F1)
                          : const Color(0xFFFDF0E6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      evento.concluido ? 'Concluído' : evento.status,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: evento.concluido
                            ? AppColors.green
                            : AppColors.orange,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.purpleSoft.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      evento.antecedencia,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.muted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                evento.descricao,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.muted,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 20,
                            color: AppColors.purple,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'DATA',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.muted,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  evento.mesLabel,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.access_time_rounded,
                            size: 20,
                            color: AppColors.purple,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'HORÁRIO',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.muted,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  evento.horario,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        _showFeedback('Editar "${evento.titulo}"');
                      },
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Editar'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.ink,
                        backgroundColor: AppColors.paper,
                        side: const BorderSide(color: AppColors.line),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 4,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          evento.concluido = !evento.concluido;
                        });
                        Navigator.pop(sheetContext);
                        _showFeedback(
                          evento.concluido
                              ? '"${evento.titulo}" concluído!'
                              : '"${evento.titulo}" marcado como pendente.',
                        );
                      },
                      icon: const Icon(Icons.check_rounded, size: 20),
                      label: Text(
                        evento.concluido ? 'Concluído' : 'Concluir',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        foregroundColor: AppColors.paper,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final eventosDia = _eventosDoDiaSelecionado;
    final labelDiaSelecionado = _semanaDezembro.firstWhere(
      (d) => d['day'] == _selectedDay,
      orElse: () => {'label': 'QUA.', 'day': _selectedDay, 'mes': 12},
    );

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'VISÃO GERAL',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.purple,
                        letterSpacing: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                          letterSpacing: -0.5,
                        ),
                        children: [
                          TextSpan(
                            text: 'Sua agenda,\n',
                            style: TextStyle(color: AppColors.ink),
                          ),
                          TextSpan(
                            text: 'em um só lugar.',
                            style: TextStyle(color: AppColors.purple),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSegmentedMode(),
                    const SizedBox(height: 18),
                    if (_viewMode == AgendaViewMode.dia)
                      _buildDiaBanner(labelDiaSelecionado['label'] as String),
                    if (_viewMode == AgendaViewMode.semana) _buildSemanaStrip(),
                    if (_viewMode == AgendaViewMode.mes) _buildMesCard(),
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatarCabecalhoData(
                            _selectedDay,
                            _mesSelecionado,
                          ),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                            letterSpacing: -0.3,
                          ),
                        ),
                        Text(
                          '${eventosDia.length} itens',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (eventosDia.isEmpty)
                      _buildEmptyDayCard()
                    else
                      ...eventosDia.map(
                        (evento) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildEventoCard(evento),
                        ),
                      ),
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

  Widget _buildSegmentedMode() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.purpleSoft.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _buildSegmentTab('Dia', AgendaViewMode.dia),
          _buildSegmentTab('Semana', AgendaViewMode.semana),
          _buildSegmentTab('Mês', AgendaViewMode.mes),
        ],
      ),
    );
  }

  Widget _buildSegmentTab(String label, AgendaViewMode mode) {
    final isSelected = _viewMode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _viewMode = mode),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.paper : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? AppColors.purple : AppColors.muted,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDiaBanner(String labelDia) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.purple,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            labelDia,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFFE7D4FC),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$_selectedDay',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.paper,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSemanaStrip() {
    return Row(
      children: List.generate(_semanaDezembro.length, (index) {
        final item = _semanaDezembro[index];
        final day = item['day'] as int;
        final isSelected = day == _selectedDay;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedDay = day;
                _mesSelecionado = item['mes'] as int;
              });
            },
            child: Container(
              margin: EdgeInsets.only(
                right: index == _semanaDezembro.length - 1 ? 0 : 6,
              ),
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.purple : AppColors.paper,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected ? AppColors.purple : AppColors.line,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    item['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? const Color(0xFFE7D4FC)
                          : AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$day',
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

  Widget _buildMesCard() {
    // Dezembro de 2026 começa na terça-feira (índice 2 em D S T Q Q S S)
    const offsetInicio = 2;
    const totalDiasMes = 31;
    final diasComEvento = _eventos.map((e) => e.dia).toSet();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMonthArrow(
                icon: Icons.chevron_left_rounded,
                onTap: () => _showFeedback('Mês de Dezembro selecionado'),
              ),
              Text(
                _nomeMesAtual,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              _buildMonthArrow(
                icon: Icons.chevron_right_rounded,
                onTap: () => _showFeedback('Mês de Dezembro selecionado'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _WeekdayHeader('D'),
              _WeekdayHeader('S'),
              _WeekdayHeader('T'),
              _WeekdayHeader('Q'),
              _WeekdayHeader('Q'),
              _WeekdayHeader('S'),
              _WeekdayHeader('S'),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: offsetInicio + totalDiasMes,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 4,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              if (index < offsetInicio) {
                return const SizedBox.shrink();
              }
              final day = index - offsetInicio + 1;
              final isSelected = day == _selectedDay;
              final hasDot = diasComEvento.contains(day);

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedDay = day;
                    _mesSelecionado = 12;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.purple : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$day',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight:
                              isSelected ? FontWeight.w800 : FontWeight.w600,
                          color: isSelected ? AppColors.paper : AppColors.ink,
                        ),
                      ),
                      if (hasDot) ...[
                        const SizedBox(height: 2),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.paper
                                : AppColors.orange,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMonthArrow({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: AppColors.ink),
      ),
    );
  }

  Widget _buildEventoCard(AgendaEvento evento) {
    return GestureDetector(
      onTap: () => _abrirDetalhesEvento(evento),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.purpleSoft.withOpacity(0.55),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                evento.horario,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.purple,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    evento.categoria,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: AppColors.purple,
                      letterSpacing: 0.9,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    evento.titulo,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                      decoration: evento.concluido
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    evento.descricao,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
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
              color: AppColors.muted,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyDayCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 18),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: const Text(
        'Nenhum compromisso registrado neste dia.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 13, color: AppColors.muted),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'label': 'Início'},
      {'icon': Icons.article_outlined, 'label': 'Aulas'},
      {'icon': Icons.check_rounded, 'label': 'Tarefas'},
      {'icon': Icons.calendar_today_rounded, 'label': 'Agenda'},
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
            final isSelected = index == 3; // Agenda ativa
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
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AulasScreen(userName: widget.userName),
                      ),
                    );
                  } else if (index == 2) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TarefasScreen(userName: widget.userName),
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.purpleSoft
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        items[index]['icon'] as IconData,
                        size: 20,
                        color: isSelected ? AppColors.purple : AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      items[index]['label'] as String,
                      style: TextStyle(
                        fontSize: 10.5,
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
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  final String text;
  const _WeekdayHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.muted,
      ),
    );
  }
}