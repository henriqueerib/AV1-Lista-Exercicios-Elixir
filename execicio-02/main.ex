defmodule Financeiro do
  def calcular_pagamento do
    # Input dos dados
    salario_fixo = ler_float("Digite o salário fixo: ")
    valor_vendas = ler_float("Digite o valor total das vendas: ")

    # Cálculo da comissão (4% = 0.04)
    comissao = valor_vendas * 0.04
    salario_final = salario_fixo + comissao

    # Exibição dos resultados
    IO.puts("\n--- Detalhamento ---")
    IO.puts("Comissão (4%): R$ #{Float.round(comissao, 2)}")
    IO.puts("Salário Final: R$ #{Float.round(salario_final, 2)}")
  end

  defp ler_float(mensagem) do
    mensagem
    |> IO.gets()
    |> String.trim()
    |> String.to_float()
  rescue

    _ ->
      input = IO.gets(mensagem) |> String.trim()
      case Integer.parse(input) do
        {num, _} -> num / 1
        :error -> 0.0
      end
  end
end

Financeiro.calcular_pagamento()
