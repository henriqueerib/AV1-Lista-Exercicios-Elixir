defmodule MenuOperacoes do
  def iniciar do
    n1 = ler_numero("Digite o primeiro número: ")
    n2 = ler_numero("Digite o segundo número: ")

    IO.puts("\n--- Escolha uma Operação ---")
    IO.puts("1. Média entre os números")
    IO.puts("2. Diferença do maior pelo menor")
    IO.puts("3. Produto entre os números")
    IO.puts("4. Divisão do primeiro pelo segundo")

    opcao = IO.gets("\nOpção: ") |> String.trim()

    executar_opcao(opcao, n1, n2)
  end

  defp executar_opcao("1", n1, n2) do
    media = (n1 + n2) / 2
    IO.puts("Média: #{media}")
  end

  defp executar_opcao("2", n1, n2) do
    diferenca = abs(n1 - n2) # abs garante o resultado positivo (maior - menor)
    IO.puts("Diferença: #{diferenca}")
  end

  defp executar_opcao("3", n1, n2) do
    IO.puts("Produto: #{n1 * n2}")
  end

  defp executar_opcao("4", n1, n2) do
    if n2 == 0 do
      IO.puts("Erro: Divisão por zero não permitida.")
    else
      IO.puts("Divisão: #{n1 / n2}")
    end
  end

  defp executar_opcao(_, _, _) do
    IO.puts("Opção inválida!")
  end

  defp ler_numero(msg) do
    input = IO.gets(msg) |> String.trim()
    case Float.parse(input) do
      {num, _} -> num
      :error -> 0.0
    end
  end
end

MenuOperacoes.iniciar()
