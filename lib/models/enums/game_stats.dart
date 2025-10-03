enum Range {
  personal("Pessoal"),
  touch("Toque"),
  short("Curto"),
  medium("Médio"),
  long("Longo"),
  veryLong("Muito Longo"),
  unlimited("Ilimitado");

  final String translation;
  const Range(this.translation);
}

enum DurationType {
  instant("Instantâneo"),
  scene("Cena"),
  sceneUntilDischarged("Cena, até ser descarregada"),
  oneRound("1 Rodada"),
  twoRound("2 Rodadas"),
  threeRound("3 Rodadas"),
  fourRound("4 Rodadas"),
  fiveRound("5 Rodadas"),
  oneDay("Um Dia"),
  oneMinute("Um Minuto"),
  tenMinutes("Dez Minutos"),
  oneHour("Uma Hora"),
  tenHours("Dez Horas"),
  oneTurn("Um Turno"),
  tenTurns("Dez Turnos"),
  OneWeek("Uma Semana"),
  oneMonth("Um Mês"),
  oneYear("Um Ano"),
  sustained("Sustentada"),
  sustainedUntilDischarged("Sustentada, até ser descarregada"),
  permanent("Permanente"),
  permanentUntilDischarged("Permanente, até ser descarregado");

  final String translation;
  const DurationType(this.translation);
}