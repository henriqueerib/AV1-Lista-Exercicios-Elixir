defmodule Concessionaria do
  def calcular_preco_final do
    custo_fabrica = ler_numero("Digite o custo de fábrica do carro: R$ ")

    # Usando o 'cond' para verificar em qual faixa o custo se encaixa
    {perc_distribuidor, perc_impostos} = cond do
      custo_fabrica <= 12000 ->
        {0.05, 0.0} # 5% distribuidor, isento de impostos

      custo_fabrica > 12000 and custo_fabrica <= 25000 ->
        {0.10, 0.15} # 10% distribuidor, 15% impostos

      custo_fabrica > 25000 ->
        {0.15, 0.20} # 15% distribuidor, 20% impostos
    end

    distribuidor = custo_fabrica * perc_distribuidor
    impostos = custo_fabrica * perc_impostos
    preco_final = custo_fabrica + distribuidor + impostos

    IO.puts("\n--- Composição do Preço ---")
    IO.puts("Custo de Fábrica: R$ #{Float.round(custo_fabrica, 2)}")
    IO.puts("Valor Distribuidor: R$ #{Float.round(distribuidor, 2)}")
    IO.puts("Valor Impostos: R$ #{Float.round(impostos, 2)}")
    IO.puts("---------------------------")
    IO.puts("Preço ao Consumidor: R$ #{Float.round(preco_final, 2)}")
  end

  defp ler_numero(msg) do
    input = IO.gets(msg) |> String.trim()
    case Float.parse(input) do
      {num, _} -> num
      :error -> 0.0
    end
  end
end

Concessionaria.calcular_preco_final()
