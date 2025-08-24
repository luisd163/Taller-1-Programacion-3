defmodule Util do
  @moduledoc """
  Módulo con funciones que se reutilizan
  - autor: Luis Daniel Gómez.
  - fecha: 2025-08-19
  - licencia: GNU GPL v3
  """

  @doc """
  Muestra un mensaje en una ventana emergente.
  # Parámetro
  - mensaje: El mensaje a mostrar.
  # Ejemplo
  iex> Util.mostrar_mensaje("¡Hola Mundo!")

  o puede usar

  "Hola Mundo"
  |> Util.mostrar_mensaje()
  """
  def mostrar_mensaje(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", mensaje])
  end

  @doc """
  Permite ingresar texto
  # Parámetro
  - mensaje para el usuario
  # Ejemplo
  Util.ingresar("Ingrese su nombre", :texto)
  """
  def ingresar(mensaje, :texto) do
    # Llama al programa Java para ingresar texto y capturar la entrada
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        IO.puts("Texto ingresado correctamente.")
        IO.puts("Entrada: #{output}")
        # Retorna la entrada sin espacios extra
        String.trim(output)

      {error, code} ->
        IO.puts("Error al ingresar el texto. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
    end
  end

  @doc """
  Permite ingresar un entero
  # Parámetro
  - mensaje para el usuario
  # Ejemplo
  Util.ingresar("Ingrese su edad", :entero)
  """
  def ingresar(mensaje, :entero) do
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        entrada = String.trim(output)

        case Integer.parse(entrada) do
          {valor, ""} ->
            IO.puts("Entero ingresado correctamente.")
            valor

          _ ->
            IO.puts("La entrada no es un entero válido: #{entrada}")
            nil
        end

      {error, code} ->
        IO.puts("Error al ingresar el entero. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
  end
  
  end

  @doc """
  Permite ingresar un número decimal
  # Parámetro
  - mensaje para el usuario
  # Ejemplo
  Util.ingresar("Ingrese su altura", :decimal)
  """
  def ingresar(mensaje, :decimal) do
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        entrada = String.trim(output)

        case Float.parse(entrada) do
          {valor, ""} ->
            IO.puts("Decimal ingresado correctamente.")
            valor

          _ ->
            IO.puts("La entrada no es un número decimal válido: #{entrada}")
            nil
        end

      {error, code} ->
        IO.puts("Error al ingresar el decimal. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
    end
  end
end
