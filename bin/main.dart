import 'dart:io';
import 'package:practica_abstraccion_y_manejo_de_excepciones/clase_padre/empleado.dart';
import 'package:practica_abstraccion_y_manejo_de_excepciones/clases_hijas/administrativo.dart';
import 'package:practica_abstraccion_y_manejo_de_excepciones/clases_hijas/gerente.dart';
import 'package:practica_abstraccion_y_manejo_de_excepciones/clases_hijas/operativo.dart';

void main(){
  List<Empleado> empleados = [];

  bool continuar = true;

  while (continuar == true) {
    stdout.write('\n\nBienvenido');
    stdout.write('\n1) Registrar Empleado \n2) Mostrar Registros \n3) Salir \n\nSeleccione una opción: ');
    int eleccion = int.parse(stdin.readLineSync()!);

    switch (eleccion) {
      case 1:
        stdout.write('Ingrese el tipo de empleado que desea registrar');
        stdout.write('\n1) Administrativo \n2) Gerente \n3) Operativo \n\nIngresa una opción: ');
        int tipo = int.parse(stdin.readLineSync()!);

        String nombre;
        int edad;
        double salarioBase;

        try{  
          stdout.write('Ingrese el nombre: ');
          nombre = Empleado.validarNombre(stdin.readLineSync()!);
          
          stdout.write('Ingrese la edad: ');
          edad = Empleado.validarEdad(int.parse(stdin.readLineSync()!));
          
          stdout.write('Ingrese el salario base (mensual): ');
          salarioBase = Empleado.validarSalario(double.parse(stdin.readLineSync()!));
        }catch(e){
          print(e);
          continue;
        }

        try{
          switch (tipo) {
            case 1:
              stdout.write('Ingrese el Bono Administrativo: ');
              double bono = EmpleadoAdministrativo.validarBono(double.parse(stdin.readLineSync()!));

              empleados.add(EmpleadoAdministrativo(nombre, edad, salarioBase, bono));

              print('\nEl empleado ha sido registrado correctamente');
              break;
            case 2:
              stdout.write('Ingrese el porcentaje de comisión (ej.: 0.2): ');
              double comision = EmpleadoGerente.validarPorcentaje(double.parse(stdin.readLineSync()!));

              empleados.add(EmpleadoGerente(nombre, edad, salarioBase, comision));

              print('\nEl empleado ha sido registrado correctamente');
              break;
            case 3:
              stdout.write('Ingresa las horas extras: ');
              int extras = EmpleadoOperativo.validarHorasExtras(int.parse(stdin.readLineSync()!));

              stdout.write('Ingresa el pago por horas extras: ');
              double pagoExtra = EmpleadoOperativo.validarPagoExtra(double.parse(stdin.readLineSync()!));

              empleados.add(EmpleadoOperativo(nombre, edad, salarioBase, extras, pagoExtra));

              print('\nEl empleado ha sido registrado correctamente');
              break;
            default:
              print('La opción seleccionada es inválida');
          }
        }catch (error){
          print(error);
        }
        break;
      case 2:
        if(empleados.isEmpty){
          print('No hay ningun empleado registrado');
        }else{

          double nomina = 0;
          double mayorSalario = 0;
          Empleado? mejorEmpleado;

          stdout.write('\n\nHoja de reporte');

          for (var emp in empleados) {
            emp.mostrarInformacion();

            double salario = emp.calcularSalario();
            nomina += salario;

            if (salario > mayorSalario) {
              mayorSalario = salario;
              mejorEmpleado = emp;
            }
          }

            double promedioSalario = nomina/empleados.length;

            stdout.write('\n\nTotal de nómina: $nomina \nPromedio de salario: ${promedioSalario.toStringAsFixed(2)} \nEmpleado con el mayor salario: ${mejorEmpleado?.nombre}');
        }
        break;
      case 3:
        print('Saliendo...');
        continuar = false;
        break;
      default:
        print('Ingresa una opción válida');
    }
  }
}