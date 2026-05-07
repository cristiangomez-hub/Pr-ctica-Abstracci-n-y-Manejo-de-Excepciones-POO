import 'package:practica_abstraccion_y_manejo_de_excepciones/exeptions/empleado_exceptions.dart';

abstract class Empleado {
  String _nombre;
  int _edad;
  double _salarioBase;

  Empleado(String nombre, int edad, double salarioBase)
    : _nombre = validarNombre(nombre),
    _edad = validarEdad(edad),
    _salarioBase = validarSalario(salarioBase);

  static String validarNombre(String nombre){
    if (nombre.isEmpty){
      throw NombreInvalidoExeption('Favor de ingresar un nombre');
    }
    return nombre;
  }

  static int validarEdad(int edad){
    if (edad < 0) {
      throw EdadInvalidaExeption('Edad inválida, favor de ingresar una edad real');
    }
    if (edad < 18){
     throw EdadInvalidaExeption('El empleado debe ser mayor de edad');
    }
    if (edad > 100) {
      throw EdadInvalidaExeption('El empleado no puede tener una edad mayor a 100 años');
    }
    return edad;
  }

  static double validarSalario(double salarioBase) {
    if (salarioBase < 9582.47) {
      throw SalarioInvalidoExeption('El salario base es inválido, no puede ser menor al salario mínimo mensual: \$9582.47');
    }
    return salarioBase;
  }

  String get nombre => _nombre;
  int get edad => _edad;
  double get salarioBase => _salarioBase;

  double calcularSalario();

  void mostrarInformacion(){
    print('\nNombre: $nombre');
    print('Edad: $edad');
    print('Salario Base: $salarioBase');
  }

  String tipoEmpleado();
}