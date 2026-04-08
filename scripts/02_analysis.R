# --- Script 02: Análise e Visualização ---

# 1. Carregar os dados limpos (o arquivo .rds que você criou no script 01)
dados_limpos <- readRDS("data/processed/dados_limpos.rds")

# 2. Configurar o arquivo de saída (salvando em 'outputs')
png("outputs/grafico_precos.png", width = 800, height = 600)

# 3. Criar o gráfico
barplot(dados_limpos$preco_com_imposto, 
        names.arg = dados_limpos$produto, 
        col = "darkorange", 
        main = "Preço dos Produtos (Com Imposto)",
        ylab = "Reais (R$)",
        xlab = "Produtos")

# 4. Fechar o arquivo e salvar
dev.off()

print("Sucesso! O gráfico foi salvo na pasta outputs/.")
