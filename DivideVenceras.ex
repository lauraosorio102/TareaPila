defmodule NumeroMayor do
  def main do
    lista = [1, 7, 3, 9]

    encontrarNumeroMayor(lista)
    |> IO.puts()
  end

  defp encontrarNumeroMayor([]), do: 0
  defp encontrarNumeroMayor([x]), do: x

  defp encontrarNumeroMayor(lista) do
    mitad = div(length(lista), 2)
    {izquierda, derecha} = Enum.split(lista, mitad)

    recorrido_izquierda = encontrarNumeroMayor(izquierda)
    recorrido_derecha = encontrarNumeroMayor(derecha)

    comparar(recorrido_izquierda, recorrido_derecha)
  end

  def comparar(recorrido_izquierda, recorrido_derecha) do
    if recorrido_izquierda >= recorrido_derecha do
      recorrido_izquierda
    else
      recorrido_derecha
    end
  end
end

NumeroMayor.main()
