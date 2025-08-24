defmodule EntradaDatos do
  def main do
    "Ingrese el mensaje:  "
    |> Util.ingresar(:texto)
    |> generar_mensaje()
    |>Util.mostrar_mensaje()
  end
  defp generar_mensaje(mensaje) do
     "#{mensaje}"
  end
end

EntradaDatos.main()
