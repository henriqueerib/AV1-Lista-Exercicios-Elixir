defmodule Calculadora do
  def calcular_multiplicacao do
    n1 = ler_numero("Digite o valor para n1: ")
    n2 = ler_numero("Digite o valor para n2: ")
    n3 = ler_numero("Digite o valor para n3: ")

    resultado = n1 * n2 * n3

    IO.puts("\n--- Resultado ---")
    IO.puts("A multiplicação de #{n1} * #{n2} * #{n3} é: #{resultado}")
  end


  defp ler_numero(mensagem) do
    mensagem
    |> IO.gets()
    |> String.trim()
    |> String.to_integer()
  end
end

Calculadora.calcular_multiplicacao()
