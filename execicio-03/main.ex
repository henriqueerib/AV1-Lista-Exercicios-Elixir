defmodule Financas do
  def calcular_saldo_restante do
    # Entrada de dados
    salario = ler_valor("Digite o salário de João: ")
    conta1 = ler_valor("Digite o valor da primeira conta: ")
    conta2 = ler_valor("Digite o valor da segunda conta: ")

    # Cálculo das contas com multa de 2% (valor * 1.02)
    valor_com_multa = fn valor -> valor * 1.02 end

    total_pago = valor_com_multa.(conta1) + valor_com_multa.(conta2)
    saldo_final = salario - total_pago

    # Exibição dos resultados
    IO.puts("\n--- Resumo das Contas ---")
    IO.puts("Total pago (com multas): R$ #{Float.round(total_pago, 2)}")
    IO.puts("Sobrou do salário: R$ #{Float.round(saldo_final, 2)}")
  end

  defp ler_valor(mensagem) do
    input = IO.gets(mensagem) |> String.trim()

    # Tentamos converter para float, se falhar (inteiro), convertemos para float manualmente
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

Financas.calcular_saldo_restante()
