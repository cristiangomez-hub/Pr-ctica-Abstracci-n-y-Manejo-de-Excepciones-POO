class ComisionInvalidaExeption implements Exception{
  String mensaje;

  ComisionInvalidaExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}