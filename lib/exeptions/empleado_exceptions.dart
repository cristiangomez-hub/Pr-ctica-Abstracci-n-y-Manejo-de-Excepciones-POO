class NombreInvalidoExeption implements Exception{
  String mensaje;

  NombreInvalidoExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}

class EdadInvalidaExeption implements Exception{
  String mensaje;

  EdadInvalidaExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}

class SalarioInvalidoExeption implements Exception{
  String mensaje;

  SalarioInvalidoExeption(this.mensaje);

  @override
  String toString() => 'Error: $mensaje';
}