defmodule EntradaDatos do
  def main do
    nombre = Util.ingresar("Ingrese su nombre: ", :texto)

    horas = Util.ingresar("Ingrese el numero de horas trabajadas: ", :entero)
    valor_por_hora = Util.ingresar("Ingrese el valor por hora: ", :decimal)

    salario = calcular_salario(horas, valor_por_hora)
    Util.mostrar_mensaje("El salario de #{nombre} es: $#{salario}")
  end
  defp calcular_salario(horas, valor_hora) do
    horas * valor_hora
  end
end

EntradaDatos.main()
