import 'package:practica_abstraccion_y_manejo_de_excepciones/clase_padre/empleado.dart';
import 'package:practica_abstraccion_y_manejo_de_excepciones/exeptions/empleadoAdmin_exeptions.dart';

class EmpleadoAdministrativo extends Empleado {
  double _bonoAdministrativo;

  EmpleadoAdministrativo(
    super.nombre,
    super.edad,
    super.salarioBase,
    double bono,
  ) : _bonoAdministrativo = validarBono(bono);

  static double validarBono(double bono) {
    if (bono < 0) {
      throw BonoInvalidoExeption('El bono no puede ser negativo');
    }
    return bono;
  }

  double get bono => _bonoAdministrativo;

  @override
  double calcularSalario() {
    return salarioBase + bono;
  }
  
  @override
  void mostrarInformacion() {
    super.mostrarInformacion();

    print('Bono: $bono');
    print('Salario final: ${calcularSalario()}');
    print('Cargo: ${tipoEmpleado()}');
  }

  @override
  String tipoEmpleado() => 'Adminitrativo';
}