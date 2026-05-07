class BonoInvalidoExeption implements Exception {
  String mensaje;

  BonoInvalidoExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}