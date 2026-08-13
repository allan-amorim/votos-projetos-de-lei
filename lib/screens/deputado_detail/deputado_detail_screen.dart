import 'package:flutter/material.dart';

import '../../models/deputado.dart';
import 'despesas_tab.dart';
import 'discursos_tab.dart';
import 'frentes_tab.dart';
import 'perfil_tab.dart';

class DeputadoDetailScreen extends StatefulWidget {
  const DeputadoDetailScreen({super.key, required this.deputado});

  final Deputado deputado;

  @override
  State<DeputadoDetailScreen> createState() => _DeputadoDetailScreenState();
}

class _DeputadoDetailScreenState extends State<DeputadoDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this)
      ..addListener(() {
        if (_tabController.index != _activeIndex) {
          setState(() => _activeIndex = _tabController.index);
        }
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deputado = widget.deputado;

    return Scaffold(
      appBar: AppBar(
        title: Text(deputado.nome),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Perfil'),
            Tab(text: 'Despesas'),
            Tab(text: 'Frentes'),
            Tab(text: 'Discursos'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _LazyTabView(
            active: _activeIndex == 0,
            builder: (_) => PerfilTab(deputado: deputado),
          ),
          _LazyTabView(
            active: _activeIndex == 1,
            builder: (_) => DespesasTab(deputadoId: deputado.id),
          ),
          _LazyTabView(
            active: _activeIndex == 2,
            builder: (_) => FrentesTab(deputadoId: deputado.id),
          ),
          _LazyTabView(
            active: _activeIndex == 3,
            builder: (_) => DiscursosTab(deputadoId: deputado.id),
          ),
        ],
      ),
    );
  }
}

/// Adia a construção (e, portanto, a busca de dados) da aba até que ela seja
/// visitada pela primeira vez, evitando 4 chamadas simultâneas à API só por
/// abrir a tela. Depois de construída, permanece viva ao trocar de aba.
class _LazyTabView extends StatefulWidget {
  const _LazyTabView({required this.active, required this.builder});

  final bool active;
  final WidgetBuilder builder;

  @override
  State<_LazyTabView> createState() => _LazyTabViewState();
}

class _LazyTabViewState extends State<_LazyTabView>
    with AutomaticKeepAliveClientMixin {
  bool _built = false;

  @override
  bool get wantKeepAlive => _built;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.active) _built = true;
    if (!_built) return const SizedBox.shrink();
    return widget.builder(context);
  }
}
