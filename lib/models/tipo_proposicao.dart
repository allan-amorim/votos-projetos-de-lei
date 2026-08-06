enum TipoProposicao {
  pec('PEC', 'Proposta de Emenda à Constituição'),
  pl('PL', 'Projeto de Lei'),
  pln('PLN', 'Projeto de Lei do Congresso Nacional'),
  pdl('PDL', 'Projeto de Decreto Legislativo'),
  mpv('MPV', 'Medida Provisória');

  const TipoProposicao(this.sigla, this.descricao);

  final String sigla;
  final String descricao;
}
