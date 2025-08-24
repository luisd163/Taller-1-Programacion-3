defmodule EntradaDatos do
  def main do
    "Ingrese el mensaje:  "
    |> Util.ingresar(:texto)
    |> numero_letras_mensaje()
    |> Util.mostrar_mensaje()
  end
  defp numero_letras_mensaje(mensaje) do
    "Numero de letras: #{String.length(mensaje)}"
  end
end

EntradaDatos.main()
