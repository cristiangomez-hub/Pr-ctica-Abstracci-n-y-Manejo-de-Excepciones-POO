import 'package:practica_abstraccion_y_manejo_de_excepciones/clase_padre/empleado.dart';
import 'package:practica_abstraccion_y_manejo_de_excepciones/exeptions/empleadoAdmin_exeptions.dart';

class EmpleadoGerente extends Empleado {
  // ignore: prefer_final_fields
  double _porcentajeComision;

  EmpleadoGerente(
    super.nombre,
    super.edad,
    super.salarioBase,
    double comision,
  ) : _porcentajeComision = validarPorcentaje(comision);

  static double validarPorcentaje(double comision) {
    if (comision < 0.0){
      throw BonoInvalidoExeption('El porcentaje de comisión no debe ser menor a 0.0');
    }
    if (comision > 1.0){
      throw BonoInvalidoExeption('El porcentaje de comision no debe ser mayor a 1.0');
    }
    return comision;
  }

  double get porcentajeComision => _porcentajeComision;

  @override
  double calcularSalario() {
    return salarioBase + (salarioBase * porcentajeComision);
  }

  @override
  String tipoEmpleado() => 'Gerente';
  
  @override
  void mostrarInformacion() {
    super.mostrarInformacion();

    print('Comisión: $porcentajeComision');
    print('Salario final: ${calcularSalario()}');
    print('Cargo: ${tipoEmpleado()}');

  }
}
