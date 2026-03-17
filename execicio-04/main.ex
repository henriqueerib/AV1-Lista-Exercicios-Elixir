defmodule Comparador do
  def verificar_menor do
    n1 = ler_numero("Digite o primeiro número: ")
    n2 = ler_numero("Digite o segundo número: ")

    menor = if n1 < n2 do
      n1
    else
      n2
    end

    IO.puts("\nO menor número entre #{n1} e #{n2} é: #{menor}")
  end

  defp ler_numero(mensagem) do
    input = IO.gets(mensagem) |> String.trim()

    case Float.parse(input) do
      {num, _} -> num
      :error ->
        case Integer.parse(input) do
          {num, _} -> num / 1
          :error -> 0.0
        end
    end
  end
end

Comparador.verificar_menor()
