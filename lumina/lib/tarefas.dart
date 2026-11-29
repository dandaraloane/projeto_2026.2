import 'package:flutter/material.dart';
import 'main.dart';
import 'aulas.dart';
import 'perfil.dart';

enum StatusTarefa { pendente, concluida }

class TarefaLembrete {
  final String id;
  String titulo;
  String descricao;
  String tipo;
  String dataLabel;
  String horario;
  DateTime dataRef;
  StatusTarefa status;

  TarefaLembrete({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.tipo,
    required this.dataLabel,
    required this.horario,
    required this.dataRef,
    this.status = StatusTarefa.pendente,
  });
}

class TarefasScreen extends StatefulWidget {
  final String userName;

  const TarefasScreen({
    super.key,
    this.userName = 'Maria Júlia',
  });

  @override
  State<TarefasScreen> createState() => _TarefasScreenState();
}

class _TarefasScreenState extends State<TarefasScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _busca = '';
  String _categoriaSelecionada = 'Todos';
  DateTime? _dataFiltro;
  bool _apenasPendentes = false;
  int _selectedNavIndex = 2;

  final List<String> _categorias = [
    'Todos',
    'Prova',
    'Trabalho',
    'Atividade',
    'Estudo',
  ];

  final List<TarefaLembrete> _itens = [
    TarefaLembrete(
      id: '1',
      titulo: 'Residência',
      descricao: 'Acompanhamento de atividades e entregas da residência.',
      tipo: 'Atividade',
      dataLabel: '03 de dez.',
      horario: '08:00',
      dataRef: DateTime(2026, 12, 3),
      status: StatusTarefa.pendente,
    ),
    TarefaLembrete(
      id: '2',
      titulo: 'Relatório e banner de Cooperação',
      descricao: 'Fechar relatório técnico e arte final do banner.',
      tipo: 'Trabalho',
      dataLabel: '04 de dez.',
      horario: '23:59',
      dataRef: DateTime(2026, 12, 4),
      status: StatusTarefa.pendente,
    ),
    TarefaLembrete(
      id: '3',
      titulo: 'Agora é curtir',
      descricao: 'Momento de descanso após as entregas da semana.',
      tipo: 'Estudo',
      dataLabel: '05 de dez.',
      horario: '18:00',
      dataRef: DateTime(2026, 12, 5),
      status: StatusTarefa.pendente,
    ),
    TarefaLembrete(
      id: '4',
      titulo: 'Revisar projetos',
      descricao: 'Revisar requisitos, protótipos e pendências das equipes.',
      tipo: 'Prova',
      dataLabel: '02 de dez.',
      horario: '17:00',
      dataRef: DateTime(2026, 12, 2),
      status: StatusTarefa.concluida,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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

  List<TarefaLembrete> get _itensFiltrados {
    return _itens.where((item) {
      final bateBusca = _busca.trim().isEmpty ||
          item.titulo.toLowerCase().contains(_busca.toLowerCase()) ||
          item.descricao.toLowerCase().contains(_busca.toLowerCase());

      final bateTipo = _categoriaSelecionada == 'Todos' ||
          item.tipo.toLowerCase() == _categoriaSelecionada.toLowerCase();

      final bateStatus =
          !_apenasPendentes || item.status == StatusTarefa.pendente;

      final bateData = _dataFiltro == null ||
          (item.dataRef.year == _dataFiltro!.year &&
              item.dataRef.month == _dataFiltro!.month &&
              item.dataRef.day == _dataFiltro!.day);

      return bateBusca && bateTipo && bateStatus && bateData;
    }).toList();
  }

  Color _corPorTipo(String tipo) {
    switch (tipo.toLowerCase()) {
      case 'prova':
        return AppColors.purple;
      case 'trabalho':
        return AppColors.blue;
      case 'atividade':
        return AppColors.green;
      case 'estudo':
        return AppColors.orange;
      default:
        return AppColors.purple;
    }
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

  // Abre a tela de perfil mantendo o nome do usuário.
  void _abrirTelaPerfil() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PerfilScreen(userName: widget.userName),
      ),
    );
  }

  Future<void> _selecionarDataFiltro() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataFiltro ?? DateTime(2026, 12, 3),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.purple,
              onPrimary: AppColors.paper,
              onSurface: AppColors.ink,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _dataFiltro = picked);
    }
  }

  String _formatarDataFiltro(DateTime? d) {
    if (d == null) return 'dd/mm/aaaa';
    final dia = d.day.toString().padLeft(2, '0');
    final mes = d.month.toString().padLeft(2, '0');
    return '$dia/$mes/${d.year}';
  }

  Future<void> _abrirFormularioLembrete({TarefaLembrete? existente}) async {
    final tituloCtrl = TextEditingController(text: existente?.titulo ?? '');
    final descCtrl = TextEditingController(text: existente?.descricao ?? '');
    String tipoSel = existente?.tipo ?? 'Prova';
    DateTime dataSel = existente?.dataRef ?? DateTime(2026, 12, 3);
    TimeOfDay horaSel = const TimeOfDay(hour: 9, minute: 0);

    if (existente != null && existente.horario.contains(':')) {
      final partes = existente.horario.split(':');
      final h = int.tryParse(partes[0]) ?? 9;
      final m = int.tryParse(partes[1]) ?? 0;
      horaSel = TimeOfDay(hour: h, minute: m);
    }

    const meses = [
      'jan.',
      'fev.',
      'mar.',
      'abr.',
      'mai.',
      'jun.',
      'jul.',
      'ago.',
      'set.',
      'out.',
      'nov.',
      'dez.',
    ];

    final resultado = await showModalBottomSheet<TarefaLembrete>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final inset = MediaQuery.of(ctx).viewInsets.bottom;
            final horaFmt =
                '${horaSel.hour.toString().padLeft(2, '0')}:${horaSel.minute.toString().padLeft(2, '0')}';
            final dataFmt =
                '${dataSel.day.toString().padLeft(2, '0')} de ${meses[dataSel.month - 1]}';

            return Container(
              margin: EdgeInsets.only(top: 48 + inset),
              padding: EdgeInsets.fromLTRB(22, 14, 22, 24 + inset),
              decoration: const BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Container(
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.line,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ORGANIZE-SE',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.purple,
                                letterSpacing: 1.4,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              existente == null
                                  ? 'Novo lembrete'
                                  : 'Editar lembrete',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(ctx),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: AppColors.paper,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.line),
                            ),
                            child: const Icon(
                              Icons.close_rounded,
                              color: AppColors.ink,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Título do lembrete *',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: tituloCtrl,
                      decoration: InputDecoration(
                        hintText: 'Ex.: Revisar projetos',
                        filled: true,
                        fillColor: AppColors.paper,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Descrição',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: descCtrl,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: 'Adicione informações importantes...',
                        filled: true,
                        fillColor: AppColors.paper,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: tipoSel,
                            decoration: InputDecoration(
                              labelText: 'Tipo',
                              filled: true,
                              fillColor: AppColors.paper,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide:
                                    const BorderSide(color: AppColors.line),
                              ),
                            ),
                            items: ['Prova', 'Trabalho', 'Atividade', 'Estudo']
                                .map((t) => DropdownMenuItem(
                                      value: t,
                                      child: Text(t),
                                    ))
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setModalState(() => tipoSel = v);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final p = await showDatePicker(
                                context: ctx,
                                initialDate: dataSel,
                                firstDate: DateTime(2024),
                                lastDate: DateTime(2030),
                              );
                              if (p != null) {
                                setModalState(() => dataSel = p);
                              }
                            },
                            icon: const Icon(Icons.calendar_today_outlined,
                                size: 16),
                            label: Text(
                              '${dataSel.day.toString().padLeft(2, '0')}/${dataSel.month.toString().padLeft(2, '0')}',
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.ink,
                              backgroundColor: AppColors.paper,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              side: const BorderSide(color: AppColors.line),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final t = await showTimePicker(
                                context: ctx,
                                initialTime: horaSel,
                              );
                              if (t != null) {
                                setModalState(() => horaSel = t);
                              }
                            },
                            icon:
                                const Icon(Icons.access_time_rounded, size: 16),
                            label: Text(horaFmt),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.ink,
                              backgroundColor: AppColors.paper,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              side: const BorderSide(color: AppColors.line),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (tituloCtrl.text.trim().isEmpty) return;
                          Navigator.pop(
                            ctx,
                            TarefaLembrete(
                              id: existente?.id ??
                                  DateTime.now()
                                      .millisecondsSinceEpoch
                                      .toString(),
                              titulo: tituloCtrl.text.trim(),
                              descricao: descCtrl.text.trim(),
                              tipo: tipoSel,
                              dataLabel: dataFmt,
                              horario: horaFmt,
                              dataRef: dataSel,
                              status:
                                  existente?.status ?? StatusTarefa.pendente,
                            ),
                          );
                        },
                        icon: const Icon(Icons.check_rounded, size: 20),
                        label: Text(
                          existente == null
                              ? 'Criar lembrete'
                              : 'Salvar alterações',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.purple,
                          foregroundColor: AppColors.paper,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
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
    );

    if (resultado != null && mounted) {
      setState(() {
        if (existente == null) {
          _itens.insert(0, resultado);
        } else {
          final idx = _itens.indexWhere((e) => e.id == existente.id);
          if (idx != -1) _itens[idx] = resultado;
        }
      });
      _showFeedback(
        existente == null
            ? 'Lembrete "${resultado.titulo}" adicionado!'
            : 'Lembrete "${resultado.titulo}" atualizado!',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _itensFiltrados;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 96),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 20),
                    _buildSearchAndFilterBar(),
                    const SizedBox(height: 14),
                    _buildCategoryChips(),
                    const SizedBox(height: 16),
                    _buildDateFilterRow(),
                    const SizedBox(height: 18),
                    _buildStatusSummaryRow(filtrados.length),
                    const SizedBox(height: 14),
                    if (filtrados.isEmpty)
                      _buildEmptyList()
                    else
                      ...filtrados.map(_buildTaskCard),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildFloatingAddReminderButton(),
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
                'Tarefas',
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SUA ROTINA',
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
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.6,
                    height: 1.12,
                  ),
                  children: [
                    TextSpan(
                      text: 'Tarefas e\n',
                      style: TextStyle(color: AppColors.ink),
                    ),
                    TextSpan(
                      text: 'lembretes.',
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
          onTap: () => _abrirFormularioLembrete(),
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.purple,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.purple.withOpacity(0.28),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.add_rounded,
              color: AppColors.paper,
              size: 26,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilterBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _busca = value),
            style: const TextStyle(fontSize: 14, color: AppColors.ink),
            decoration: InputDecoration(
              hintText: 'Buscar lembrete...',
              hintStyle: TextStyle(
                color: AppColors.muted.withOpacity(0.75),
                fontSize: 13.5,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppColors.muted,
                size: 20,
              ),
              filled: true,
              fillColor: AppColors.paper,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.line),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide:
                    const BorderSide(color: AppColors.purple, width: 1.4),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            setState(() => _apenasPendentes = !_apenasPendentes);
            _showFeedback(
              _apenasPendentes
                  ? 'Mostrando apenas pendentes'
                  : 'Mostrando pendentes e concluídas',
            );
          },
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _apenasPendentes ? AppColors.purpleDark : AppColors.purple,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.filter_list_rounded,
              color: AppColors.paper,
              size: 21,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categorias.map((categoria) {
          final isSelected = _categoriaSelecionada == categoria;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _categoriaSelecionada = categoria),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.ink : AppColors.paper,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.ink : AppColors.line,
                  ),
                ),
                child: Text(
                  categoria,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? AppColors.paper : AppColors.muted,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDateFilterRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            Icon(
              Icons.calendar_today_outlined,
              size: 16,
              color: AppColors.purple,
            ),
            SizedBox(width: 8),
            Text(
              'Filtrar por data',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.muted,
              ),
            ),
          ],
        ),
        Row(
          children: [
            if (_dataFiltro != null)
              GestureDetector(
                onTap: () => setState(() => _dataFiltro = null),
                child: const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: AppColors.muted,
                  ),
                ),
              ),
            GestureDetector(
              onTap: _selecionarDataFiltro,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _formatarDataFiltro(_dataFiltro),
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: _dataFiltro == null
                            ? AppColors.muted
                            : AppColors.ink,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: AppColors.ink,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusSummaryRow(int total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$total ${total == 1 ? 'atividade' : 'atividades'}',
          style: const TextStyle(
            fontSize: 12.5,
            color: AppColors.muted,
            fontWeight: FontWeight.w500,
          ),
        ),
        Row(
          children: const [
            CircleAvatar(radius: 3.5, backgroundColor: AppColors.orange),
            SizedBox(width: 5),
            Text(
              'Pendente',
              style: TextStyle(fontSize: 11.5, color: AppColors.muted),
            ),
            SizedBox(width: 12),
            CircleAvatar(radius: 3.5, backgroundColor: AppColors.green),
            SizedBox(width: 5),
            Text(
              'Concluída',
              style: TextStyle(fontSize: 11.5, color: AppColors.muted),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTaskCard(TarefaLembrete item) {
    final isConcluida = item.status == StatusTarefa.concluida;
    final corTipo = _corPorTipo(item.tipo);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                item.status = isConcluida
                    ? StatusTarefa.pendente
                    : StatusTarefa.concluida;
              });
            },
            child: Container(
              width: 28,
              height: 28,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: isConcluida
                    ? const Color(0xFFE6F5F1)
                    : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isConcluida ? AppColors.green : AppColors.purple,
                  width: 1.5,
                ),
              ),
              child: isConcluida
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: AppColors.green,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.tipo.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: corTipo,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${item.dataLabel} · ${item.horario}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  item.titulo,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: isConcluida ? AppColors.muted : AppColors.ink,
                    decoration:
                        isConcluida ? TextDecoration.lineThrough : null,
                  ),
                ),
                if (item.descricao.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    item.descricao,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 6),
          Row(
            children: [
              GestureDetector(
                onTap: () => _abrirFormularioLembrete(existente: item),
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.edit_outlined,
                    size: 18,
                    color: AppColors.muted,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _itens.removeWhere((e) => e.id == item.id);
                  });
                  _showFeedback('"${item.titulo}" removido');
                },
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 18,
                    color: AppColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyList() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.event_available_outlined,
            color: AppColors.purple,
            size: 28,
          ),
          SizedBox(height: 10),
          Text(
            'Nenhuma tarefa encontrada',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Tente ajustar os filtros ou criar um novo lembrete.',
            style: TextStyle(fontSize: 12.5, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingAddReminderButton() {
    return GestureDetector(
      onTap: () => _abrirFormularioLembrete(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.purple,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: AppColors.purple.withOpacity(0.32),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded, color: AppColors.paper, size: 20),
            SizedBox(width: 8),
            Text(
              'Novo lembrete',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.paper,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'label': 'Início'},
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

            return GestureDetector(
              onTap: () {
                if (index == 0) {
                  Navigator.pop(context);
                } else if (index == 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AulasScreen(userName: widget.userName),
                    ),
                  );
                } else if (index == 4) {
                  _abrirTelaPerfil();
                } else {
                  setState(() => _selectedNavIndex = index);
                  if (index != 2) {
                    _showFeedback('Aba $label em breve');
                  }
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isActive ? AppColors.purpleSoft : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icon,
                      size: 22,
                      color: isActive ? AppColors.purple : AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                          isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive ? AppColors.purple : AppColors.muted,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}