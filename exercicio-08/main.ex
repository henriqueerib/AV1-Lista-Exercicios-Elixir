defmodule Censo do
  def processar do
    IO.puts("--- Cadastro de 6 Pessoas ---")

    # Coleta os dados de 6 pessoas
    pessoas = Enum.map(1..6, fn i ->
      IO.puts("\nDados da pessoa #{i}:")
      %{
        idade: ler_int("Idade: "),
        altura: ler_float("Altura (ex: 1.75): "),
        peso: ler_float("Peso (kg): "),
        olhos: ler_string("Cor dos olhos (A, P, V, C): "),
        cabelo: ler_string("Cor do cabelo (P, C, L, R): ")
      }
    end)

    # a. Pessoas > 50 anos e peso < 60 kg
    qtd_a = Enum.count(pessoas, fn p -> p.idade > 50 and p.peso < 60 end)

    # b. Média das idades das pessoas com altura < 1.50m
    pessoas_baixas = Enum.filter(pessoas, fn p -> p.altura < 1.50 end)
    media_idades_b = if length(pessoas_baixas) > 0 do
      Enum.reduce(pessoas_baixas, 0, fn p, acc -> p.idade + acc end) / length(pessoas_baixas)
    else
      0
    end

    # c. Porcentagem de olhos azuis (A)
    olhos_azuis = Enum.count(pessoas, fn p -> p.olhos == "A" end)
    porcentagem_c = (olhos_azuis / 6) * 100

    # d. Ruivas (R) que não possuem olhos azuis (A)
    ruivas_nao_azuis = Enum.count(pessoas, fn p -> p.cabelo == "R" and p.olhos != "A" end)

    # Exibição dos Resultados
    IO.puts("\n======= RESULTADOS =======")
    IO.puts("a) Pessoas > 50 anos e peso < 60kg: #{qtd_a}")
    IO.puts("b) Média de idade (altura < 1.50m): #{Float.round(media_idades_b, 2)} anos")
    IO.puts("c) Porcentagem de olhos azuis: #{Float.round(porcentagem_c, 2)}%")
    IO.puts("d) Ruivas sem olhos azuis: #{ruivas_nao_azuis}")
  end

  # Auxiliares para leitura
  defp ler_int(msg), do: IO.gets(msg) |> String.trim() |> String.to_integer()

  defp ler_float(msg) do
    input = IO.gets(msg) |> String.trim()
    case Float.parse(input) do
      {val, _} -> val
      :error -> String.to_integer(input) / 1
    end
  end

  defp ler_string(msg), do: IO.gets(msg) |> String.trim() |> String.upcase()
end

Censo.processar()
