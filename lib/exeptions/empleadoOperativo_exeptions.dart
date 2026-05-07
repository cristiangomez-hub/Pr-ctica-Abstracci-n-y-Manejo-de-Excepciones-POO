class HorasExtrasInvalidasExeption implements Exception{
  String mensaje;

  HorasExtrasInvalidasExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}


class PagoHoraExtraInvalidoExeption implements Exception{
  String mensaje;

  PagoHoraExtraInvalidoExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}