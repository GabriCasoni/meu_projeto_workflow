file.exists("data/processed/dados_limpos.rds")
# Garante que estamos lendo do lugar certo
dados <- read.csv("data/raw/dados_brutos.csv")

# Faz a transformação
dados$preco_com_imposto <- dados$preco * 1.10

# Cria a pasta processed caso ela não exista (segurança extra)
if(!dir.exists("data/processed")) dir.create("data/processed", recursive = TRUE)

# Salva o arquivo
saveRDS(dados, "data/processed/dados_limpos.rds")

print("Agora o arquivo foi criado!")
