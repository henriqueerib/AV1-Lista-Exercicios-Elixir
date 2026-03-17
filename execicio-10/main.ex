defmodule MediaIdades do
  def iniciar do
    IO.puts("Digite as idades (digite 0 para finalizar):")
    loop_leitura([], 0)
  end

  # Caso de parada: se a idade digitada for 0
  defp loop_leitura(lista, 0) when length(lista) > 0 do
    exibir_media(lista)
  end

  defp loop_leitura([], 0) do
    IO.puts("Nenhuma idade foi digitada.")
  end

  # Caso de continuação: lê a idade e chama a função de novo
  defp loop_leitura(lista, _idade_anterior) do
    idade = IO.gets("Idade: ") |> String.trim() |> String.to_integer()

    if idade == 0 do
      loop_leitura(lista, 0)
    else
      loop_leitura([idade | lista], idade)
    end
  end

  defp exibir_media(lista) do
    soma = Enum.sum(lista)
    qtd = length(lista)
    media = soma / qtd
    IO.puts("\n--- Estatísticas ---")
    IO.puts("Quantidade de idades: #{qtd}")
    IO.puts("Média das idades: #{Float.round(media, 2)}")
  end
end

MediaIdades.iniciar()
