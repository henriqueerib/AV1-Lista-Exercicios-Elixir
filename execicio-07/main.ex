defmodule Teatro do
  def gerar_tabela_lucros do
    IO.puts("Preço | Qtd Ingressos | Despesa | Lucro")
    IO.puts("----------------------------------------")

    # Criamos uma lista de preços de 5.0 até 1.0, diminuindo 0.50
    # Como o Range do Elixir (5..1) só pula de 1 em 1, vamos gerar os passos manualmente
    precos = [5.0, 4.5, 4.0, 3.5, 3.0, 2.5, 2.0, 1.5, 1.0]

    # Mapeamos os dados para cada preço
    dados = Enum.map(precos, fn preco ->
      qtd = calcular_quantidade(preco)
      lucro = (preco * qtd) - 200.0

      IO.puts("R$ #{Float.round(preco, 2)} | #{qtd} | R$ 200.00 | R$ #{Float.round(lucro, 2)}")

      %{preco: preco, lucro: lucro, qtd: qtd}
    end)

    # Encontramos o lucro máximo
    melhor_cenario = Enum.max_by(dados, fn c -> c.lucro end)

    IO.puts("----------------------------------------")
    IO.puts("\n--- MELHOR CENÁRIO ---")
    IO.puts("Lucro Máximo: R$ #{Float.round(melhor_cenario.lucro, 2)}")
    IO.puts("Preço do Ingresso: R$ #{Float.round(melhor_cenario.preco, 2)}")
    IO.puts("Quantidade Vendida: #{melhor_cenario.qtd}")
  end

  # Função para calcular a quantidade baseada na regra:
  # A cada R$ 0,50 a menos que R$ 5,00, aumenta 26 ingressos.
  defp calcular_quantidade(preco) do
    diferenca = 5.0 - preco
    passos = diferenca / 0.5
    120 + (passos * 26) |> round()
  end
end

Teatro.gerar_tabela_lucros()
