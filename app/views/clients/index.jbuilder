json.array!(@clients) do |client|
   # Nota: Este template não é acionado porque o controller renderiza JSON diretamente.
   json.extract! client, :id, :name, :cdp, :phone
end
