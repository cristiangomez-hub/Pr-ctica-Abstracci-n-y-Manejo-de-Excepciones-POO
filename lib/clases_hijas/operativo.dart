import 'package:practica_abstraccion_y_manejo_de_excepciones/clase_padre/empleado.dart';
import 'package:practica_abstraccion_y_manejo_de_excepciones/exeptions/empleadoOperativo_exeptions.dart';

class EmpleadoOperativo extends Empleado {
  int horasExtras;
  double pagoHoraExtra;

  EmpleadoOperativo(
    super.nombre,
    super.edad,
    super.salarioBase,
    int extras,
    double pagoExtra,
  ) : horasExtras = validarHorasExtras(extras), pagoHoraExtra = validarPagoExtra(pagoExtra);

  static int validarHorasExtras(int extras) {
    if (extras < 0) {
      throw HorasExtrasInvalidasExeption('Las horas extras no pueden ser negativas');
    }
    if (extras > 50) {
      throw HorasExtrasInvalidasExeption('Las horas extras no pueden ser mayores a 50 horas');
    }
    return extras;
  }

  static double validarPagoExtra(double pagoExtra){
    if (pagoExtra <= 0) {
      throw PagoHoraExtraInvalidoExeption('El pago por horas extra no puede ser negativo');
    }
    return pagoExtra;
  }

  @override
  double calcularSalario() {
    return salarioBase + (horasExtras * pagoHoraExtra);
  }

  @override
  void mostrarInformacion(){
    super.mostrarInformacion();

    print('Horas extras trabajadas: $horasExtras');
    print('Salario final: ${calcularSalario()}');
    print('Cargo: ${tipoEmpleado()}');

  }

  @override
  String tipoEmpleado() => 'Operativo';
}