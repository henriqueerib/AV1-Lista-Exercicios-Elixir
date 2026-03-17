defmodule Contador do
  def processar do
    IO.puts("Digite 10 números:")

    # Coleta 10 números do usuário e coloca numa lista
    numeros = Enum.map(1..10, fn i ->
      ler_numero("Número #{i}: ")
    end)

    # Reduz a lista para um mapa de somas
    resultado = Enum.reduce(numeros, %{pares: 0, impares: 0}, fn x, acc ->
      if rem(x, 2) == 0 do
        %{acc | pares: acc.pares + x}
      else
        %{acc | impares: acc.impares + x}
      end
    end)

    IO.puts("\n--- Resultado ---")
    IO.puts("Soma dos Pares: #{resultado.pares}")
    IO.puts("Soma dos Ímpares: #{resultado.impares}")
  end

  defp ler_numero(msg) do
    IO.gets(msg) |> String.trim() |> String.to_integer()
  end
end

Contador.processar()
